package Model;

import java.util.ArrayList;

public class Totalvote {
String Number;int votes;

private ArrayList<MViewResult> list;

public ArrayList<MViewResult> getList() {
	return list;
}

public void setList(ArrayList<MViewResult> list2) {
	this.list = list2;
}
public String getNumber() {
	return Number;
}

public void setNumber(String number) {
	Number = number;
}

public int getVotes() {
	return votes;
}

public void setVotes(int votes) {
	this.votes = votes;
}

}
