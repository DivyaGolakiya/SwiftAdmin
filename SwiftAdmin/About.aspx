<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="About.aspx.cs" Inherits="SwiftAdmin.About" %>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Swift Admin – About
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ═══════════════ ABOUT HERO ═══════════════ -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <h1 class="fw-bold mb-3">About Swift Brew</h1>
                    <p class="lead text-muted">A passion for tea &amp; coffee, served with love.</p>
                    <p>Swift Brew was founded in 2015 with a simple mission: bring the world's finest
                       teas and coffees to your neighbourhood. We believe every cup should be an
                       experience — from the first aroma to the very last sip.</p>
                    <p>Our team of certified baristas and tea specialists curate every blend with care,
                       ensuring quality, sustainability, and flavour in everything we serve.</p>
                    <a href="Contact.aspx" class="btn btn-danger px-4 mt-2">
                        <i class="fa fa-envelope me-2"></i>Get In Touch
                    </a>
                </div>
                <div class="col-lg-6 text-center">
                    <div style="font-size:9rem;line-height:1;">☕</div>
                    <p class="text-muted mt-3 fst-italic">"Life is too short for bad coffee."</p>
                </div>
            </div>
        </div>
    </section>

    <!-- ═══════════════ OUR VALUES ═══════════════ -->
    <section class="py-5">
        <div class="container text-center">
            <h2 class="fw-bold mb-5">Our Values</h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm p-4 h-100">
                        <div class="fs-1 mb-3">🌿</div>
                        <h5 class="fw-bold">Sustainability</h5>
                        <p class="text-muted">We source ethically and reduce our environmental footprint at every step.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm p-4 h-100">
                        <div class="fs-1 mb-3">💛</div>
                        <h5 class="fw-bold">Community</h5>
                        <p class="text-muted">We're more than a café — we're a gathering place for our neighbourhood.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm p-4 h-100">
                        <div class="fs-1 mb-3">⭐</div>
                        <h5 class="fw-bold">Excellence</h5>
                        <p class="text-muted">From sourcing to brewing, we settle for nothing less than the best.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
