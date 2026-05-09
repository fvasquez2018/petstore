package examples.pets;

import com.intuit.karate.junit5.Karate;

public class FindPetByStatus {
    @Karate.Test
    Karate testFindPet(){
        return Karate.run("findPetByStatus").relativeTo(getClass());
    }
}
