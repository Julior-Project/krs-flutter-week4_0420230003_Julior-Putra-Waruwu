# krs_application

UX explanation
This page is designed to let the user add a course in a simple, structured way:
1. AppBar with Title
    - Shows “Add Course” clearly at the top so the user knows what they are doing.
    - Standard Flutter AppBar keeps the UI familiar.

2. Padding & Layout
    - Padding around the form keeps everything neat, avoiding clutter near the edges.
    - Column layout places fields vertically, which is natural for forms.

3. Text Fields
    - Course Name → lets the user type the name.
    - Shows an error immediately if left empty.
    - Trimming spaces avoids accidental empty submissions like " ".
    - Credits → number input only (keyboardType: TextInputType.number).
    - Shows error if input is not a valid positive number.
    - Helps prevent invalid data entry.

4. Dropdown for Semester
    - Only allows the user to choose Semester 1 to 8.
    - Reduces input mistakes because the user cannot type invalid semesters.
    - Makes selection fast and visual rather than free text.

5. Checkbox for Mandatory Course
    - Clear toggle for “Mandatory Course” with descriptive label.
    - User can see status immediately.
    - Optional choice – no validation is needed, which avoids frustration.

6. Submit Button
    - Full-width button for easier tapping.
    - Only triggers submission if all validations pass, preventing errors.

Why this is a good choiche?

1. Validation
    - _formKey.currentState!.validate() ensures data integrity before sending.
    - Prevents app crashes (e.g., trying to parse "abc" as a number).

2. Controlled form fields with TextEditingController
    - Gives access to the input anytime in the code.
    - Easy to trim, parse, and send data back.

3. Using Dropdown & Checkbox for controlled inputs
    - Reduces errors from free text input
    - Guides user choices (good UX principle: “restrict what the user can do wrong”).

4. Navigator.pop with data
    - Makes this page reusable.
    - Previous page receives the course info directly as a map.
    - No global variables needed – simple and clean data flow.

5. Flutter best practices
    - setState() ensures UI updates immediately when dropdown or checkbox changes.
    - Proper padding, spacing (SizedBox) → visually pleasing form.

Main Logic of the code

1. Initialization 
    - _formKey → controls validation.
    - nameController, creditController → store typed values.
    - selectedSemester → default semester value.
    - isMandatory → default false.

2. Form Fields
    - Course Name → must not be empty.
    - Credits → must be a number > 0.
    - Semester → user selects from dropdown.
    - Mandatory → user checks or leaves unchecked.

3. Validation 
    - onSubmit() checks all fields:
        if (_formKey.currentState!.validate())

    - If any validator fails → shows error messages, stops submission.

4. Data Submission
    - If all fields are valid → create a map of course data:

        {
            "name": nameController.text.trim(),
            "credits": int.parse(creditController.text),
            "semester": selectedSemester,
            "mandatory": isMandatory,
        }
    
    - Navigator.pop(context, {...}) sends data back to the previous screen.

5. State
    - setState() is used to update dropdown and checkbox values dynamically, so UI reflects user changes immediately.