#include "ros/ros.h"
#include "RosTest/person_data.h"

int main(int argc, char **argv)
{
  ros::init(argc, argv, "publisher_node");
  ros::NodeHandle nh; // Starting the node with a NodeHandle
  ros::Publisher chatter_pub = nh.advertise<RosTest::person_data>("chatter", 1000);
  ros::Rate loop_rate(10); //How often to publish the message (10Hz)

  while (ros::ok())
  {
    RosTest::person_data person_data;
    person_data.name = "Loura";
    person_data.age = 30;
    person_data.color = "blue";

    chatter_pub.publish(person_data);
    ros::spinOnce(); //Check for callbacks
    loop_rate.sleep();
  }

  return 0;
}