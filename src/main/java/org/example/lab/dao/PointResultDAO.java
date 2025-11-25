package org.example.lab.dao;

import org.example.lab.entities.PointResult;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Named;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

@Named
@ApplicationScoped
public class PointResultDAO {
    private final List<PointResult> results = new CopyOnWriteArrayList<>();
    private long nextId = 1;

    public void save(PointResult result) {
        System.out.println("=== СОХРАНЕНИЕ РЕЗУЛЬТАТА ===");
        System.out.println("До сохранения: " + results.size() + " результатов");

        try {
            result.setId(nextId++);
            results.add(0, result);
            System.out.println("После сохранения: " + results.size() + " результатов");
            System.out.println("Сохранен результат: X=" + result.getX() +
                    ", Y=" + result.getY() + ", R=" + result.getR() +
                    ", Hit=" + result.getHit());
        } catch (Exception e) {
            System.err.println("ОШИБКА СОХРАНЕНИЯ: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public List<PointResult> findAll() {
        System.out.println("=== ВОЗВРАЩАЕМ " + results.size() + " РЕЗУЛЬТАТОВ ===");
        return new ArrayList<>(results);
    }

    public void clearResults() {
        results.clear();
        nextId = 1;
    }
}