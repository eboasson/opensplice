package org.omg.CORBA;

public final class ORB {
    private ORB() {
    }

    public static ORB init() {
        return new ORB();
    }
}
