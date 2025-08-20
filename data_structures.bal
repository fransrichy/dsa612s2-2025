import ballerina/io;

public type CourseDetail record {|
    int code;
    string designation;
    int credit;
|};

public function main() {
    CourseDetail c_detail = {
        code: 1234,
        designation: "Philosophy",
        credit: 20
    };
    print_course_details(c_detail);
    
    map<string> the_songs = {
        "You are the one": "Let it rain",
        "Subcity": "Crossroads",
        "Smoke and Ashes": "New Beginning"
    };
    print_albums(the_songs);
}