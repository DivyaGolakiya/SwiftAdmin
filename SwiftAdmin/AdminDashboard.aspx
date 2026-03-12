<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs"
         Inherits="SwiftAdmin.AdminDashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>SwiftAdmin – Dashboard</title>
    <!-- Bootstrap 5 CDN -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
          crossorigin="anonymous" />
    <style>
        body { background-color: #f0f2f5; }
        .navbar-brand { font-weight: 700; letter-spacing: 1px; }
        .navbar-brand span { color: #e94560; }
        .card-stat { border-left: 4px solid; border-radius: .5rem; }
        .card-stat.products  { border-color: #0d6efd; }
        .card-stat.low-stock { border-color: #ffc107; }
        .card-stat.out-stock { border-color: #dc3545; }
        .section-card { border-radius: .75rem; box-shadow: 0 2px 12px rgba(0,0,0,.07); }
        th { white-space: nowrap; }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <!-- ═══════════════ NAV BAR ═══════════════ -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3">
            <a class="navbar-brand" href="#">Swift<span>Admin</span></a>
            <span class="navbar-text text-white-50 ms-3 small d-none d-md-inline">
                Small Business Admin Portal
            </span>
            <div class="ms-auto d-flex align-items-center gap-3">
                <span class="text-white-50 small">
                    Logged in as&nbsp;<strong class="text-white">
                        <asp:Literal ID="litUsername" runat="server" /></strong>
                </span>
                <asp:Button ID="btnLogout" runat="server" Text="Logout"
                    CssClass="btn btn-outline-light btn-sm"
                    OnClick="btnLogout_Click" CausesValidation="false" />
            </div>
        </nav>

        <div class="container-fluid py-4 px-4">

            <!-- ═══════════════ SUCCESS / ERROR ALERTS ═══════════════ -->
            <asp:Panel ID="pnlSuccess" runat="server" Visible="false"
                CssClass="alert alert-success alert-dismissible fade show" role="alert">
                <asp:Literal ID="litSuccess" runat="server" />
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </asp:Panel>

            <asp:Panel ID="pnlError" runat="server" Visible="false"
                CssClass="alert alert-danger alert-dismissible fade show" role="alert">
                <asp:Literal ID="litError" runat="server" />
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </asp:Panel>

            <!-- ═══════════════ STAT CARDS ═══════════════ -->
            <div class="row g-3 mb-4">
                <div class="col-sm-6 col-lg-4">
                    <div class="card card-stat products p-3">
                        <div class="text-muted small mb-1">Total Products</div>
                        <div class="fs-2 fw-bold text-primary">
                            <asp:Literal ID="litTotalProducts" runat="server" Text="0" /></div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-4">
                    <div class="card card-stat low-stock p-3">
                        <div class="text-muted small mb-1">Low Stock (&lt; 10 units)</div>
                        <div class="fs-2 fw-bold text-warning">
                            <asp:Literal ID="litLowStock" runat="server" Text="0" /></div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-4">
                    <div class="card card-stat out-stock p-3">
                        <div class="text-muted small mb-1">Out of Stock</div>
                        <div class="fs-2 fw-bold text-danger">
                            <asp:Literal ID="litOutOfStock" runat="server" Text="0" /></div>
                    </div>
                </div>
            </div>

            <!-- ═══════════════ ADD / EDIT PRODUCT FORM ═══════════════ -->
            <div class="card section-card mb-4">
                <div class="card-header bg-white fw-semibold border-bottom">
                    <asp:Literal ID="litFormTitle" runat="server" Text="➕ Add New Product" />
                </div>
                <div class="card-body">
                    <asp:HiddenField ID="hfEditId" runat="server" Value="0" />

                    <div class="row g-3 align-items-end">
                        <!-- Product Name -->
                        <div class="col-md-5">
                            <label class="form-label fw-semibold">Product Name</label>
                            <asp:TextBox ID="txtName" runat="server"
                                CssClass="form-control" placeholder="e.g. Espresso" MaxLength="200" />
                            <asp:RequiredFieldValidator
                                ID="rfvName" runat="server"
                                ControlToValidate="txtName"
                                ErrorMessage="Product name is required."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ProductForm" />
                        </div>

                        <!-- Price -->
                        <div class="col-md-3">
                            <label class="form-label fw-semibold">Price ($)</label>
                            <asp:TextBox ID="txtPrice" runat="server"
                                CssClass="form-control" placeholder="0.00" MaxLength="12" />
                            <asp:RequiredFieldValidator
                                ID="rfvPrice" runat="server"
                                ControlToValidate="txtPrice"
                                ErrorMessage="Price is required."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ProductForm" />
                            <asp:RegularExpressionValidator
                                ID="revPrice" runat="server"
                                ControlToValidate="txtPrice"
                                ValidationExpression="^\d+(\.\d{1,2})?$"
                                ErrorMessage="Enter a valid price (e.g. 3.50)."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ProductForm" />
                        </div>

                        <!-- Stock -->
                        <div class="col-md-2">
                            <label class="form-label fw-semibold">Stock</label>
                            <asp:TextBox ID="txtStock" runat="server"
                                CssClass="form-control" placeholder="0" MaxLength="9" />
                            <asp:RequiredFieldValidator
                                ID="rfvStock" runat="server"
                                ControlToValidate="txtStock"
                                ErrorMessage="Stock is required."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ProductForm" />
                            <asp:RegularExpressionValidator
                                ID="revStock" runat="server"
                                ControlToValidate="txtStock"
                                ValidationExpression="^\d+$"
                                ErrorMessage="Stock must be a whole number."
                                CssClass="text-danger small" Display="Dynamic"
                                ValidationGroup="ProductForm" />
                        </div>

                        <!-- Buttons -->
                        <div class="col-md-2 d-flex gap-2">
                            <asp:Button ID="btnSave" runat="server"
                                Text="Save"
                                CssClass="btn btn-primary w-100"
                                OnClick="btnSave_Click"
                                ValidationGroup="ProductForm" />
                            <asp:Button ID="btnCancelEdit" runat="server"
                                Text="Cancel"
                                CssClass="btn btn-secondary"
                                OnClick="btnCancelEdit_Click"
                                CausesValidation="false"
                                Visible="false" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- ═══════════════ PRODUCTS GRID ═══════════════ -->
            <div class="card section-card">
                <div class="card-header bg-white fw-semibold border-bottom d-flex justify-content-between align-items-center">
                    <span>📦 Products</span>
                    <span class="badge bg-secondary">
                        <asp:Literal ID="litGridCount" runat="server" Text="0" /> items
                    </span>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <asp:GridView ID="gvProducts" runat="server"
                            CssClass="table table-hover table-striped mb-0 align-middle"
                            AutoGenerateColumns="false"
                            DataKeyNames="Id"
                            OnRowCommand="gvProducts_RowCommand"
                            EmptyDataText="No products found. Add one above."
                            GridLines="None"
                            HeaderStyle-CssClass="table-dark">

                            <Columns>
                                <asp:BoundField DataField="Id"    HeaderText="#"     ReadOnly="true"
                                    HeaderStyle-Width="50px" ItemStyle-CssClass="text-muted" />
                                <asp:BoundField DataField="Name"  HeaderText="Product Name" />
                                <asp:BoundField DataField="Price" HeaderText="Price"
                                    DataFormatString="{0:C}"
                                    HtmlEncode="false"
                                    HeaderStyle-Width="120px" />
                                <asp:TemplateField HeaderText="Stock" HeaderStyle-Width="120px">
                                    <ItemTemplate>
                                        <span class='badge <%# GetStockBadge((int)Eval("Stock")) %>'>
                                            <%# Eval("Stock") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actions" HeaderStyle-Width="140px"
                                    ItemStyle-CssClass="text-end pe-3">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbEdit" runat="server"
                                            CommandName="EditProduct"
                                            CommandArgument='<%# Eval("Id") %>'
                                            CssClass="btn btn-sm btn-outline-primary me-1"
                                            CausesValidation="false">Edit</asp:LinkButton>
                                        <asp:LinkButton ID="lbDelete" runat="server"
                                            CommandName="DeleteProduct"
                                            CommandArgument='<%# Eval("Id") %>'
                                            CssClass="btn btn-sm btn-outline-danger"
                                            CausesValidation="false"
                                            OnClientClick="return confirm('Delete this product?');">Delete</asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>

        </div><!-- /container-fluid -->

    </form>

    <!-- Bootstrap 5 JS bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc4s9bIOgUxi8T/jzmXVKoqMN0XnBoak+q5ogNcTRoE"
            crossorigin="anonymous"></script>
</body>
</html>
