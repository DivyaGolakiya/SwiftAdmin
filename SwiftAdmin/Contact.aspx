<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Contact.aspx.cs" Inherits="SwiftAdmin.Contact" %>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Swift Admin – Contact
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">

    <section class="py-5">
        <div class="container">
            <div class="row">

                <!-- ═══ CONTACT FORM ═══ -->
                <div class="col-lg-7">
                    <h1 class="fw-bold mb-1">Contact Us</h1>
                    <p class="text-muted mb-4">
                        We'd love to hear from you. Fill in the form below and we'll be in touch.
                    </p>

                    <!-- Success message -->
                    <asp:Panel ID="pnlSuccess" runat="server" Visible="false"
                        CssClass="alert alert-success" role="alert">
                        <i class="fa fa-check-circle me-2"></i>
                        Thank you! Your message has been sent.
                    </asp:Panel>

                    <div class="card border-0 shadow p-4">

                        <!-- Full Name -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Full Name</label>
                            <asp:TextBox ID="txtContactName" runat="server"
                                CssClass="form-control" placeholder="Jane Smith" MaxLength="100" />
                            <asp:RequiredFieldValidator ID="rfvName" runat="server"
                                ControlToValidate="txtContactName"
                                ErrorMessage="Name is required."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ContactForm" />
                        </div>

                        <!-- Email Address -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email Address</label>
                            <asp:TextBox ID="txtContactEmail" runat="server"
                                CssClass="form-control" placeholder="jane@example.com" MaxLength="200" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                ControlToValidate="txtContactEmail"
                                ErrorMessage="Email is required."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ContactForm" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                ControlToValidate="txtContactEmail"
                                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                ErrorMessage="Enter a valid email address."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ContactForm" />
                        </div>

                        <!-- Message -->
                        <div class="mb-4">
                            <label class="form-label fw-semibold">Message</label>
                            <asp:TextBox ID="txtMessage" runat="server"
                                TextMode="MultiLine" Rows="5"
                                CssClass="form-control" placeholder="How can we help?" MaxLength="1000" />
                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                                ControlToValidate="txtMessage"
                                ErrorMessage="Message is required."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ContactForm" />
                        </div>

                        <!-- Submit -->
                        <div class="d-grid">
                            <asp:Button ID="btnSubmit" runat="server"
                                Text="Send Message"
                                CssClass="btn btn-danger btn-lg fw-semibold"
                                OnClick="btnSubmit_Click"
                                ValidationGroup="ContactForm" />
                        </div>
                    </div>
                </div><!-- /col -->

                <!-- ═══ LOCATION INFO ═══ -->
                <div class="col-lg-4 offset-lg-1 mt-4 mt-lg-0">
                    <h5 class="fw-bold mb-3">Find Us</h5>
                    <ul class="list-unstyled text-muted">
                        <li class="mb-3">
                            <i class="fa fa-map-marker-alt text-danger me-2"></i>
                            123 Brew Street, Café Town, CA 90210
                        </li>
                        <li class="mb-3">
                            <i class="fa fa-phone text-danger me-2"></i>
                            (555) 123-4567
                        </li>
                        <li class="mb-3">
                            <i class="fa fa-envelope text-danger me-2"></i>
                            hello@swiftbrew.com
                        </li>
                        <li class="mb-2">
                            <i class="fa fa-clock text-danger me-2"></i>
                            Mon–Fri: 7 am – 8 pm
                        </li>
                        <li>
                            <i class="fa fa-clock text-danger me-2"></i>
                            Sat–Sun: 8 am – 6 pm
                        </li>
                    </ul>
                </div><!-- /col -->

            </div><!-- /row -->
        </div><!-- /container -->
    </section>

</asp:Content>
