package System;

public class Project {
    public String id;
    public String name;
    public double goal;
    public String deadline;
    public double currentAmount;
    public String category;

    public Project(String id,String name,double goal,String deadline,double currentAmount,String category){
        this.id=id;
        this.name=name;
        this.goal=goal;
        this.deadline=deadline;
        this.currentAmount=currentAmount;
        this.category=category;
    }
}