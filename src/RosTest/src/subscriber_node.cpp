#include "ros/ros.h"
#include "RosTest/person_data.h"

void writeMsgToLog(const RosTest::person_data & person_data)
{
    ROS_INFO(" name : %s", person_data.name.c_str());
    ROS_INFO(" age : %i", person_data.age);
    ROS_INFO(" color : %s", person_data.color.c_str());

}
int main(int argc, char **argv)
{
  ros::init(argc, argv, "subscriber");
  ros::NodeHandle nh;
  ros::Subscriber sub = nh.subscribe("chatter", 1000, writeMsgToLog); // the third argument is the callback function that will be called when a message is received

  ros::spin();

  return 0;
}