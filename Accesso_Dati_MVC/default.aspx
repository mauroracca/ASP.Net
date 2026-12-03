<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="Accesso_Dati_MVC._default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Accesso ai dati</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous" />
</head>
<body>
    <form id="form1" runat="server">
        <asp:Panel ID="pnlTabella" runat="server" CssClass="m-4 container bg-dark text-white 
            border border-3 border-danger rounded-3 mx-auto p-5">
            <asp:GridView ID="tabUser" runat="server" CssClass="table table-dark table-striped mt-4" OnSelectedIndexChanged="tabUser_SelectedIndexChanged" ClientIDMode="AutoID">
                <Columns>
                    <asp:ButtonField ButtonType="Button" ControlStyle-CssClass="btn btn-danger" CommandName="Select" HeaderText="Modifica" ShowHeader="true" Text="Modifica" /><%-- il comando Select genera l'evento SelectIndexChanged --%>
                </Columns>
            </asp:GridView>
            <asp:Button ID="btnAggiungi" runat="server" Text="AGGIUNGI" CssClass="btn btn-primary d-block mx-auto w-50 mt-4" OnClick="btnAggiungi_Click" />
        </asp:Panel>
        <asp:Panel ID="pnlScheda" runat="server" CssClass="m-4 container bg-warning mx-auto p-5">
            <div class="form-group mt-4">
                <div class="mt-3">
                    <label for="txtMatricola" class="form-label">Matricola</label>
                    <asp:TextBox ID="txtMatricola" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="mt-3">
                    <label for="txtCognome" class="form-label">Cognome</label>
                    <asp:TextBox ID="txtCognome" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="mt-3">
                    <label for="txtNome" class="form-label">Nome</label>
                    <asp:TextBox ID="txtNome" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="mt-3">
                    <label for="txtDataN" class="form-label">DataN</label>
                    <asp:TextBox ID="txtDataN" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="mt-3">
                    <label for="txtCodCl" class="form-label">Cod. Classe</label>
                    <asp:TextBox ID="txtCodCl" runat="server" CssClass="form-control"></asp:TextBox>
                     <%--Creare Scripts\classe.js (in Visual Studio: Aggiungi → Nuovo elemento → File JavaScript):
                         
                         function mostraClasse() {
                            document.getElementById('pnlClasse').style.display = 'block';
                         }

                         function nascondiClasse() {
                            document.getElementById('pnlClasse').style.display = 'none';
                         }
                        
                         Collegarlo nell'<head> di default.aspx:
                         <script src="Scripts/classe.js"></script>
                         
                         Sostituire gli onclick con le chiamate alle funzioni:
                         <button type="button" class="btn btn-primary" onclick="mostraClasse()">Mostra Classe</button>
                         <button type="button" class="btn btn-primary" onclick="nascondiClasse()">Nascondi Classe</button>
                        
                         --%>

                    <button type="button" class="btn btn-primary" onclick="document.getElementById('pnlClasse').style.display='block'">Mostra Classe</button>
                    <button type="button" class="btn btn-primary" onclick="document.getElementById('pnlClasse').style.display='none'">Nascondi Classe</button>
                    <div id="pnlClasse" style="display:none;">
                        <div class="mt-3">
                            <label for="txtNomeCl" class="form-label">Nome Classe</label>
                            <asp:TextBox ID="txtNomeCl" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="mt-3">
                            <label for="txtSpec" class="form-label">Specializzaione</label>
                            <asp:TextBox ID="txtSpec" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <div class="mt-3">
                    <label for="txtStage" class="form-label">Stage</label>
                    <asp:TextBox ID="txtStage" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="mt-3">
                    <asp:Button ID="btnOK" runat="server" Text="OK" CssClass="btn btn-primary" OnClick="btnOK_Click" />
                    <asp:Button ID="btnElimina" runat="server" Text="ELIMINA" CssClass="btn btn-primary" OnClick="btnElimina_Click" />
                    <asp:Button ID="btnAnnulla" runat="server" Text="ANNULLA" CssClass="btn btn-primary" OnClick="btnAnnulla_Click" />
                </div>

            </div>
        </asp:Panel>

    </form>
</body>
</html>
