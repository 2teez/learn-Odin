package com.practice.rectangle;

import static java.lang.System.out;

class RectangleMain {

    public static void main(String[] args) {
        var rect = new Rectangle(0, 0, 20, 10);
        out.println(rect);
    }
}

record Rectangle(float x, float y, float width, float height) {}
