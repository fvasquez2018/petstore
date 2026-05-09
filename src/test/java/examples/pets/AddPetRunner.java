package examples.pets;

import com.intuit.karate.junit5.Karate;

public class AddPetRunner {
    @Karate.Test
    Karate testAddPet(){
        return Karate.run("addPet").relativeTo(getClass());
    }
}
