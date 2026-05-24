 package Controller;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import Model.Contender;
import Util.DBConnection;
@MultipartConfig
public class ContenderAdd extends HttpServlet{
	String btn;
			protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
				Contender stu=new Contender();//unicode error solution
				resp.setContentType("text/html;charset=UTF-8");
				req.setCharacterEncoding("UTF-8");
				stu.setTitle(req.getParameter("MainTitle"));
					stu.setNumber(req.getParameter("Number"));
					stu.setName(req.getParameter("Name"));
					stu.setType(req.getParameter("Type"));
					String[] imageArr=new String[4];
					Part file1=req.getPart("image1");
					  Part file2=req.getPart("image2");
					  Part file3=req.getPart("image3");
					 Part file4=req.getPart("image4");
					 
					 String imageFileName1=uploadImage(file1);
					 String imageFileName2=uploadImage(file2);
					 String imageFileName3=uploadImage(file3);
					 String imageFileName4=uploadImage(file4);
					 imageArr[0]=imageFileName1;
					 imageArr[1]=imageFileName2;
					 imageArr[2]=imageFileName3;
					 imageArr[3]=imageFileName4;
					 stu.setImageFile(imageArr);
					 btn=req.getParameter("btn");
					if(stu.getNumber()!=" "|| stu.getName()!=" "||stu.getTitle()!=" ") {
							if(save(stu)) {
								req.setAttribute("MSG", "Add Successful!");
								RequestDispatcher rd=req.getRequestDispatcher("contender.jsp");
								rd.forward(req, resp);
							}
					}
				}
					
			private String uploadImage(Part file) throws IOException {
				 String imageFileName=file.getSubmittedFileName();
				 String uploadPath="D:\\Project\\Project1\\image\\"+imageFileName;//add
				 System.out.println("Upload path :"+uploadPath);
					FileOutputStream fos=new FileOutputStream(uploadPath);
					InputStream is=file.getInputStream();
					byte[] data=new byte[is.available()];
					is.read(data);
					fos.write(data);
					fos.close();
				return imageFileName;
				
			}

			private boolean save(Contender stu) {
				boolean flag=false;
				try {
				String sql="insert into Contender(MainTitle,Number,Name,Type,image1,image2,image3,image4)values(?,?,?,?,?,?,?,?)";
						Connection con=DBConnection.openConnection();
						PreparedStatement ps=con.prepareStatement(sql);
						ps.setString(1,stu.getTitle());
						ps.setString(2,stu.getNumber());
						ps.setString(3,stu.getName());
						ps.setString(4,stu.getType());
						ps.setString(5,stu.getImageFile()[0]);
						ps.setString(6,stu.getImageFile()[1]);
						ps.setString(7,stu.getImageFile()[2]);
						ps.setString(8,stu.getImageFile()[3]);
						int row=ps.executeUpdate();
						if(row>0) {
							flag=true;
						}
					}catch(Exception e) {
						e.printStackTrace();
					}
					return flag;
			}

			@Override
			protected void doGet(HttpServletRequest req, HttpServletResponse resp)
					throws ServletException, IOException {
				String Maintitle=req.getParameter("MainTitle");
				int noOfPrice=Integer.parseInt(req.getParameter("Number"));
				
				
				try {
					String sql="insert into Event(MainTitle,noofprice)values(?,?)";
							Connection con=DBConnection.openConnection();
							PreparedStatement ps=con.prepareStatement(sql);
							ps.setString(1,Maintitle);
							ps.setInt(2,noOfPrice);
							int row=ps.executeUpdate();
						}catch(Exception e) {
							e.printStackTrace();
						}
			}
			

}
