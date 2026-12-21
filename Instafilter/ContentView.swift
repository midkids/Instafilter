//
//  ContentView.swift
//  Instafilter
//
//  Created by Myron Snelson on 9/30/26.
//
// How property wrappers become structs
// Responding to state changes using onChange()
// Showing multiple options with confirmationDialog()
// Integrating Core Image with SwiftUI
// Showing empty states with ContentUnavailableView
// Loading photos from the user's photo library

// Added these imports to allow us to use CoreImage
import CoreImage
import CoreImage.CIFilterBuiltins

// Added this import to use photo picker
import PhotosUI

import SwiftUI

// struct ContentView: View {
/*
    // @State is a property wrapper
    // and it creates a State struct behind the scenes
    // Shift + cmd + o = open quickly
    // With open quickly, you can bring up documentation on
    // anything, including protocols, views, modifiers, structs et al
    // In this case, we typed in State
    // With this, we see that our value in the struct is non-mutating
    // SwiftUI is given a new value that can be modified
    // The stuct itself never changes
    // So, the didSet below is watching the State struct for
    // changes, which is never does
    // The slider bypasses the setter and adjusts the value directly
    // Whereas the button goes through the non-mutating setter
    // rather than the non-mutating value and therefore
    // will trigger the didSet property observe
 
    @State private var blurAmount = 0.0 {
        // Problem: this print statement is not activated
        // by changing the slider, but it is activated
        // by the pressing of the randcom blur button
        // To fix this, we have to use the .onChange modifier
        // which tells SwiftUI to run a function of our
        // choosing whenever a particular value changes
        // SwiftUI will pass in both old and new values
        // to the function
        didSet {
            print("New value is: \(blurAmount)")
        }
    }
*/
    

/*
    @State private var blurAmount = 0.0
    var body: some View {
        VStack {
            Text("Hello, world!")
                .blur(radius: blurAmount)
            Slider(value: $blurAmount, in: 0...20)
            // This onChange modifier WILL activate the print
            // statement each time the slider is changed
                .onChange(of: blurAmount) {
                    oldValue, newValue in
                    print("New value is: \(newValue)")
                }
            // Presssing the button will also update the slider
            // to the random amount of blur
            Button("Random Blur") {
                blurAmount = Double.random(in: 0...20)
            }
        }
    }
 */

/*
    // The confirmation dialog which is an alternative to alert
    // that is great when you want to show many options
    // Confirmation dialog's slide up from the bottom and can
    // have as many buttons as you want and can be dismissed
    // by tapping cancel or by tapping the view behind
    // the dialog
    // They are very similar to alerts in that both:
    // - can be created by attaching a modifier to our view
    // - are shown by SwiftUI automatically when a condition
    //   of our choosing becomes true
    // - can be filled with buttons to take various actions
    // - can optionally have a second closure attached to show
    //   an extra message
    @State private var showingConfirmation = false
    @State private var backgroundColor = Color.black
    var body: some View {
        Button("Hello World!") {
            showingConfirmation.toggle()
        }
        // These hard-coded values are intentional
        //
        .frame(width: 300, height: 300)
        .background(backgroundColor)
        // Confirmation dialog
        // It accepts three parameters
        // 1. the title to show
        // 2. the binding to decide whether or not it is showing
        //    right now
        // 3. a closure containing all the buttons that should be
        //    provided inside it
        //    usually as a trailing closure
        // IMPORTANT: You do not have to have a cancel button
        // as the last button, but you should have a cancel button
        // to make that a clear option for the user
        .confirmationDialog("Change background", isPresented: $showingConfirmation) {
            Button("Red") { backgroundColor = .red }
            Button("Green") { backgroundColor = .green }
            Button("Blue") { backgroundColor = .blue}
            // This cancel button that includes the cancel role
            // is shown in the training video, but it
            // does not work.
            // SwiftUI presents the confirmation dialog as a popover
            // and omits the .cancel button because tapping outside
            // the popover is the system-provided cancellation
            // gesture.
            // Button("Cancel", role: .cancel) { }
            
            // Removing role: .cancel prevents the system from
            // treating it as the replaceable system-dismiss action,
            // so it should remain visible. The tradeoff is that it
            // won’t receive the platform’s special Cancel semantics
            // or styling.
            Button("Cancel") { }
        } message: {
            Text("Selected a new color")
        }
    }
}
 */

/*
struct ContentView: View {
    // An image is a SwiftUI view
    // Which means it is something we can position and size
    // inside our SwiftUI hierarchy
    // However, it ultimately is something that gets displayed
    
    // SwiftUI image cannot apply filters like CoreImage (UIKIt)
    // Apple gives us three other image types to work with
    // and you must use all three if you want to work with CoreImage
    // 1. UIImage - can work with a variety of image types (png, animations)
    //    It is the standard image type for UIKIt
    // 2. CGImage - the CG means it comes from CoreGraphics
    //    It is simpler than UIImage, it is just a two-dimensional
    //    array of pixels
    // 3. CIImage - the CI means it comes from CoreImage
    //    It is special; it stores the information required to
    //    produce a picture; it is an image recipe rather than
    //    actual pixels you can put on a screen
    // IMPORTANT: These three image types are pure data
    //    They hold image information
    //    We cannot place them into a SwiftUI view hierarchy
    //    We can manipulate them freely, then present the results
    //    in a SwiftUI view
    //    They work great for manipulating the image data
    //    before showing them on a screen
   
    @State private var image: Image?
    var body: some View {
        VStack {
            // By default this image is nil
            // and therefore it won't trigger the on appear modifier
            // But putting it in a VStack, it will trigger
            // the onAppear modifier
            // This is an optional image
            image?
                .resizable()
                .scaledToFit()
        }
        .onAppear(perform: loadImage)
    }
    func loadImage() {
        // Image handles loading images from our Asset Catalog
        // nimage = Image(.example)
        // Here we change the load image to create a UIImage
        // from our example image
        // Then we will manipulate it using CoreImage
        let inputImage = UIImage(resource: .example)
        // Here we put that UIImage into a CIImage
        let beginImage = CIImage(image: inputImage)
        
        // Here we make a core image context and a
        // core image filter
        // For this example, we will use a very simple
        // Sepia tone filter
        // The effect runs from 0 (no sepia tone effect)
        // to 1 (full sepia tone effect)
        // IMPORTANT: There are MANY other filter available
        // Here we try pixellate and twirlDistortion
        let context = CIContext()
        // let currentFilter = CIFilter.sepiaTone()
        // let currentFilter = CIFilter.pixellate()
        
        let currentFilter = CIFilter.twirlDistortion()
        
        currentFilter.inputImage = beginImage
        let amount = 1.0
        // We can read the input keys for our current filter
        let inputKeys = currentFilter.inputKeys
        // And then we will use these keys to adjust the
        // various inputs
        // If this filter supports intensity or scale
        // change it to our amount variable value
        // currentFilter.intensity = 1
        // currentFilter.scale = 5
        if inputKeys.contains(kCIInputIntensityKey) {
            currentFilter.setValue(amount, forKey: kCIInputIntensityKey)
        }
        if inputKeys.contains(kCIInputScaleKey) {
            currentFilter.setValue(amount * 200, forKey: kCIInputScaleKey)
        }
        
        currentFilter.radius = 400
        currentFilter.center = CGPoint(x: inputImage.size.width / 2, y: inputImage.size.height / 2)
        
        // Now we will convert output of our filter
        // to a SwiftUI Image that we can display in our view
        // The easiest thing to do is:
        // 1. read the image from our output filter
        //    which will be another CIIMage
        //    This might fail, so it will return an optional
        // 2. ask our context to convert a CGImage
        //    from that output image
        //    This might fail, and so returns an optional
        // 3. convert the CIImage into a UIImage
        // 4. and finally convert a UIImage into a SwiftUI Image
        
        // Step 1
        guard let outputImage = currentFilter.outputImage else {return}
        // Step 2
        // outputImage.extent tells it to use the entire image
        guard let cgImage = context.createCGImage(outputImage, from: outputImage.extent) else {return}
        // Step 3
        let uiImage = UIImage(cgImage: cgImage)
        // Step 4
        image = Image(uiImage: uiImage)
        
    }
}
 */

/*
// You can use the ContentUnvailable when your app starts
// It it much better than showing a blank screen
struct ContentView: View {
    var body: some View {
        // ContentUnavailableView("No snippets", systemImage: "swift", description: Text("You don't have any saved snippets yet"))
        ContentUnavailableView {
            Label("No snippets", systemImage: "swift")
        } description: {
            Text("You don't have any saved snippets yet.")
        } actions: {
            Button("Create snippet") {
                // more code here
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
 */


// SwiftUI's photo picker view provides us with a simple ways to
// import one or more pictures from our user's photo library
// To avoid performance problems, this capability is given to us
// via a special type called photo pickers item which you can then
// load asynchronously into a SwiftUI image view
// This process consists of five steps:
// 1. Add import PhotosUI
// 2. Make two properties in ContentView
//    one to store the photo picker item
//    one to store the SwiftUI image view
// 3. Add a photo pickers view somewhere in your
//    SwiftUI view hierarchy
//    It has to have a title to show the user as a button
//    It has to have a binding - where to store the selection
//    And ideally some kind of filter to indicate what kind
//    of data you want to load - in this case, we will use images
//    which includes live photos, regular photos, and more
// 4. Watch the picker item for changes; when it changes, it
//    means the user has chosen a picture from the library
//    to import
// 5. We call a methods on our picker item called load
//    transferable type; it copys the image from the photo
//    library into our SwiftUI code, making it ready to
//    display on the screen

struct ContentView: View {
    // This variable points to the photo library object
    // It must be optional because there is no
    // photo picker item slection by default
    @State private var pickerItem: PhotosPickerItem?
    
    // To handle more than one selected picture,
    // Create an empty array of photo picker items
    @State private var pickerItems = [PhotosPickerItem]()
    
    // This variable holds the loaded image data
    // It must be optional because there is no default image
    @State private var selectedImage: Image?
    
    // To handle more than one selected picture,
    // Create an empty array of images
    @State private var selectedImages = [Image]()
    
    var body: some View {
        VStack {
            // Need matching to limit our selections to only images
            // PhotosPicker("Select a picture", selection: $pickerItem, matching: .images)
            //selectedImage?
            //    .resizable()
            //    .scaledToFit()
            
            // More than one photo, but limited to three
            PhotosPicker(selection: $pickerItems, maxSelectionCount: 3, matching: .images) {
                Label("Select a picture", systemImage: "photo")
            }
            ScrollView {
                ForEach(0..<selectedImages.count, id: \.self) { i in
                    selectedImages[i]
                        .resizable()
                        .scaledToFit()
                }
            }
         
        // For more than one picture
        // }.onChange(of: pickerItem) {
        }.onChange(of: pickerItems) {
            // Start a new ansynchronous task
            //Task {
            //    do {
            //        selectedImage = try await pickerItem?.loadTransferable(type: Image.self)
            //    } catch {
            //        print("Failed to load photo: \(error)")
            //    }
            
            // For more than one image
            Task {
                selectedImages.removeAll()
                for item in pickerItems {
                    do {
                        if let loadedImage = try await item.loadTransferable(type: Image.self) {
                            selectedImages.append(loadedImage)
                        }
                    } catch {
                        print("Failed to load photo: \(error)")
                    }
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
