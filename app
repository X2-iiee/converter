
import streamlit as st

# -------------------------------
# PAGE CONFIGURATION
# -------------------------------
st.set_page_config(
    page_title="Unit Converter App",
    page_icon="🔄",
    layout="centered"
)

# -------------------------------
# CUSTOM CSS
# -------------------------------
st.markdown("""
<style>
.main {
    background-color: #f4f7fb;
}
.title {
    text-align: center;
    color: #1565C0;
    font-size: 38px;
    font-weight: bold;
}
.subtitle {
    text-align: center;
    color: #555555;
    font-size: 18px;
}
.result {
    background-color: #e3f2fd;
    padding: 20px;
    border-radius: 12px;
    text-align: center;
    color: #0d47a1;
    font-size: 25px;
    font-weight: bold;
}
</style>
""", unsafe_allow_html=True)

# -------------------------------
# APPLICATION TITLE
# -------------------------------
st.markdown(
    '<div class="title">🔄 UNIT CONVERTER SYSTEM</div>',
    unsafe_allow_html=True
)

st.markdown(
    '<div class="subtitle">Convert different units easily and accurately!</div>',
    unsafe_allow_html=True
)

st.divider()

# -------------------------------
# CONVERSION CATEGORY
# -------------------------------
st.subheader("Select Conversion Category")

category = st.selectbox(
    "Choose your conversion:",
    [
        "Millimeter to Centimeter",
        "Millimeter to Meter",
        "Kilometer to Meter",
        "Liter to Cubic Centimeter",
        "Celsius to Kelvin"
    ]
)

st.divider()

# -------------------------------
# USER INPUT
# -------------------------------
st.subheader("Enter Your Value")

value = st.number_input(
    "Enter the value you want to convert:",
    min_value=0.0,
    value=10.0,
    step=1.0
)

# -------------------------------
# CONVERSION LOGIC
# -------------------------------
if st.button("🔄 Convert Now", use_container_width=True):

    if category == "Millimeter to Centimeter":
        result = value / 10
        unit = "cm"

    elif category == "Millimeter to Meter":
        result = value / 1000
        unit = "m"

    elif category == "Kilometer to Meter":
        result = value * 1000
        unit = "m"

    elif category == "Liter to Cubic Centimeter":
        result = value * 1000
        unit = "cm³"

    elif category == "Celsius to Kelvin":
        result = value + 273.15
        unit = "K"

    # ---------------------------
    # DISPLAY RESULT
    # ---------------------------
    st.success("Conversion Completed Successfully!")

    st.markdown(
        f'<div class="result">{result:,.4f} {unit}</div>',
        unsafe_allow_html=True
    )

    st.write(
        f"**Original Value:** {value} "
        f"| **Conversion:** {category}"
    )

# -------------------------------
# CONVERSION FORMULAS
# -------------------------------
st.divider()

with st.expander("📘 View Conversion Formulas"):

    st.write("1. mm to cm = mm ÷ 10")
    st.write("2. mm to m = mm ÷ 1000")
    st.write("3. km to m = km × 1000")
    st.write("4. Liter to cm³ = Liter × 1000")
    st.write("5. Celsius to Kelvin = Celsius + 273.15")

# -------------------------------
# FOOTER
# -------------------------------
st.divider()

st.markdown(
    "<center>Developed using Python and Streamlit ❤️</center>",
    unsafe_allow_html=True
)
