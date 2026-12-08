from app import multiply


def test_positive_numbers():
    assert multiply(3, 4) == 12


def test_zero():
    assert multiply(5, 0) == 0


def test_negative_numbers():
    assert multiply(-2, 3) == -6

    