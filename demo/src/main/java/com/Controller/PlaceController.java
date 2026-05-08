package com.Controller;

import java.util.Arrays;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.Model.Place;
import com.Model.PlaceRepository;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class PlaceController {

    @Autowired
    private PlaceRepository placeRepository;

    @GetMapping("/getAllPlace")
    public List<Place> getAllPlace() {
        // Nếu DB trống, tự thêm vài dữ liệu mẫu để Flutter có cái hiển thị
        if (placeRepository.count() == 0) {
            placeRepository.save(new Place("Hai An", 4.0));
            placeRepository.save(new Place("Sai Gon", 4.5));
        }
        return placeRepository.findAll();
    }
}