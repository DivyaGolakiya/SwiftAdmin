<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Default.aspx.cs" Inherits="SwiftAdmin._Default" %>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Swift Admin – Home
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ═══════════════ HERO SECTION ═══════════════ -->
    <section class="d-flex align-items-center text-white"
             style="min-height:90vh;background:linear-gradient(135deg,#1a0a00 0%,#3d1c00 50%,#6b2d0f 100%);">
        <div class="container text-center py-5">
            <span class="badge bg-danger mb-3 px-3 py-2 fs-6">
                ☕ Premium Tea &amp; Coffee
            </span>
            <h1 class="display-3 fw-bold mb-3">Brewed to Perfection</h1>
            <p class="lead mb-4" style="color:rgba(255,255,255,.85);">
                Discover our handcrafted teas, artisan coffees &amp; freshly baked pastries.<br />
                Every sip tells a story. Every bite is a moment.
            </p>
            <div class="d-flex justify-content-center gap-3 flex-wrap">
                <a href="About.aspx" class="btn btn-danger btn-lg px-4 py-2 fw-semibold">
                    <i class="fa fa-leaf me-2"></i>Our Story
                </a>
                <a href="Contact.aspx" class="btn btn-outline-light btn-lg px-4 py-2 fw-semibold">
                    <i class="fa fa-map-marker-alt me-2"></i>Find Us
                </a>
            </div>
        </div>
    </section>

    <!-- ═══════════════ WHY CHOOSE US ═══════════════ -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="fw-bold">Why Choose Swift Brew?</h2>
                <p class="text-muted">Quality you can taste, service you'll love</p>
            </div>
            <div class="row g-4 text-center">
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm p-4">
                        <div class="fs-1 mb-3">🍃</div>
                        <h5 class="fw-bold">Premium Ingredients</h5>
                        <p class="text-muted">Sourced directly from the finest estates around the world.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm p-4">
                        <div class="fs-1 mb-3">☕</div>
                        <h5 class="fw-bold">Expert Brewing</h5>
                        <p class="text-muted">Our trained baristas bring out the best in every blend.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm p-4">
                        <div class="fs-1 mb-3">🏡</div>
                        <h5 class="fw-bold">Cozy Atmosphere</h5>
                        <p class="text-muted">A warm space to relax, work, or catch up with friends.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ═══════════════ FEATURED MENU ═══════════════ -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="fw-bold">Featured Menu</h2>
                <p class="text-muted">Some of our most-loved items</p>
            </div>
            <div class="row g-4 justify-content-center">
                <div class="col-sm-6 col-md-4 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center p-3">
                        <div class="fs-2 mb-2">☕</div>
                        <h6 class="fw-bold">Espresso</h6>
                        <p class="text-muted small">Rich &amp; bold – pure coffee essence</p>
                        <span class="badge bg-danger">$3.50</span>
                    </div>
                </div>
                <div class="col-sm-6 col-md-4 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center p-3">
                        <div class="fs-2 mb-2">☕</div>
                        <h6 class="fw-bold">Cappuccino</h6>
                        <p class="text-muted small">Espresso with velvety steamed milk foam</p>
                        <span class="badge bg-danger">$4.25</span>
                    </div>
                </div>
                <div class="col-sm-6 col-md-4 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center p-3">
                        <div class="fs-2 mb-2">🍵</div>
                        <h6 class="fw-bold">Green Tea</h6>
                        <p class="text-muted small">Refreshing &amp; full of antioxidants</p>
                        <span class="badge bg-success">$2.75</span>
                    </div>
                </div>
                <div class="col-sm-6 col-md-4 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm text-center p-3">
                        <div class="fs-2 mb-2">🥐</div>
                        <h6 class="fw-bold">Croissant</h6>
                        <p class="text-muted small">Flaky, buttery, freshly baked daily</p>
                        <span class="badge bg-warning text-dark">$3.00</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
