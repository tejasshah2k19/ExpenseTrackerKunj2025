package com.util;

public class Validators {

	public static boolean isAlpha(String data) {
		String alphaRegEx = "[a-zA-Z]+";
		return data.matches(alphaRegEx);
	}

	public static int passwordStrength(String data) {

		int alpha = 0, digit = 0, special = 0;
		if (isAlpha(data)) {
			alpha = 1;
		}

		return alpha + digit + special;
	}
}
