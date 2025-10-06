package helpers;

import com.github.javafaker.Faker;

public class DataGenerator {

    public static int getRandomValue() {
        Faker faker = new Faker();
        int randomNumber = faker.random().nextInt(1, 999);
        return randomNumber;
    }

}
