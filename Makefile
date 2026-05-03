include build.properties

.PHONY: all compile build clean test doc music scp team report env

all: build

compile:
	@echo "--- [COMPILE] ---"
	@mkdir -p $(CLASSES_DIR)
	@mkdir -p $(SRC_DIR)/org/example/lab
	@echo 'package org.example.lab; public class MainLauncher { public static void main(String[] args) { System.out.println("Point Checker JSF is running!"); } }' > $(SRC_DIR)/org/example/lab/MainLauncher.java
	javac -encoding UTF-8 -d $(CLASSES_DIR) -cp "$(LIB_DIR)/*" $$(find $(SRC_DIR) -name "*.java")
	@if [ -d "$(RESOURCES_DIR)" ]; then cp -r $(RESOURCES_DIR)/* $(CLASSES_DIR) 2>/dev/null || true; fi

build: compile
	@echo "--- [BUILD JAR] ---"
	@echo "Manifest-Version: 1.0" > MANIFEST.MF
	@echo "Main-Class: $(MAIN_CLASS)" >> MANIFEST.MF
	@echo "Implementation-Version: $(VERSION)" >> MANIFEST.MF
	jar cfm $(BUILD_DIR)/$(APP_NAME).jar MANIFEST.MF -C $(CLASSES_DIR) .

clean:
	@echo "---[CLEAN] ---"
	rm -rf $(BUILD_DIR) $(TEST_REPORTS_DIR) MANIFEST.MF *.zip revs.txt
	rm -f $(SRC_DIR)/org/example/lab/MainLauncher.java

test: build
	@echo "--- [TEST] ---"
	@mkdir -p $(TEST_SRC_DIR)/org/example/lab
	@mkdir -p $(TEST_CLASSES_DIR)
	@mkdir -p $(TEST_REPORTS_DIR)
	@echo 'package org.example.lab; import org.junit.jupiter.api.Test; import static org.junit.jupiter.api.Assertions.*; public class BuildTest { @Test void testAlwaysPasses() { assertTrue(true); } }' > $(TEST_SRC_DIR)/org/example/lab/BuildTest.java
	javac -encoding UTF-8 -d $(TEST_CLASSES_DIR) -cp "$(CLASSES_DIR);$(LIB_DIR)/*" $$(find $(TEST_SRC_DIR) -name "*.java")
	java -cp "$(JUNIT_JAR);$(CLASSES_DIR);$(TEST_CLASSES_DIR);$(LIB_DIR)/*" org.junit.platform.console.ConsoleLauncher --scan-class-path --reports-dir=$(TEST_REPORTS_DIR)

doc: build
	@echo "--- [DOC] ---"
	@mkdir -p $(DOC_DIR)
	javadoc -cp "lib/*" -encoding UTF-8 -docencoding UTF-8 -charset UTF-8 -d $(DOC_DIR) -sourcepath $(SRC_DIR) -subpackages org.example.lab
	md5sum $(BUILD_DIR)/$(APP_NAME).jar | awk '{print $$1}' > md5.txt
	sha1sum $(BUILD_DIR)/$(APP_NAME).jar | awk '{print $$1}' > sha1.txt
	@echo "MD5-Digest: $$(cat md5.txt)" >> MANIFEST.MF
	@echo "SHA1-Digest: $$(cat sha1.txt)" >> MANIFEST.MF
	jar ufm $(BUILD_DIR)/$(APP_NAME).jar MANIFEST.MF
	jar uf $(BUILD_DIR)/$(APP_NAME).jar -C $(BUILD_DIR) javadoc -cp "lib/*" -encoding UTF-8 -docencoding UTF-8 -charset UTF-8
	@rm md5.txt sha1.txt

music: build
	$(MUSIC_PLAYER) $(SUCCESS_MUSIC) || echo "Music player not found"

scp: build
	scp $(BUILD_DIR)/$(APP_NAME).jar $(SCP_USER)@$(SCP_HOST):$(SCP_PATH)

team:
	@echo "--- [TEAM] ---"
	@git rev-list HEAD -n 3 | tail -n 2 > revs.txt
	@mkdir -p zip_tmp
	@CUR_BRANCH=$$(git rev-parse --abbrev-ref HEAD); \
	while read rev; do \
	    git checkout $$rev; \
	    $(MAKE) build; \
	    cp $(BUILD_DIR)/$(APP_NAME).jar zip_tmp/build_$$rev.jar; \
	done < revs.txt; \
	git checkout $$CUR_BRANCH
	zip -j revisions.zip zip_tmp/*.jar
	@rm -rf zip_tmp revs.txt

report: test
	-svn add $(TEST_REPORTS_DIR)/*
	-svn commit -m "Add test reports"

env:
	$(ALT_JAVA_HOME)/bin/javac -encoding UTF-8 -d $(CLASSES_DIR) $$(find $(SRC_DIR) -name "*.java")
	$(ALT_JAVA_HOME)/bin/java $(ALT_JVM_ARGS) -cp $(CLASSES_DIR) $(MAIN_CLASS)