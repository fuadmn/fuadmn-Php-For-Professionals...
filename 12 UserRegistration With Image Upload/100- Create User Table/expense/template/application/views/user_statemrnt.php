<?php

include 'header.php';
include 'sidebar.php';
?>



<div class="pcoded-main-container">
        <div class="pcoded-wrapper">
            <div class="pcoded-content">
                <div class="pcoded-inner-content">
                    <!-- [ breadcrumb ] start -->

                    <!-- [ breadcrumb ] end -->
                    <div class="main-body">
                        <div class="page-wrapper">
                           <div class="row">
                           <div class="col-xl-12">
                                    <div class="card">
                                        <div class="card-header">
                                            <h5>Basic Table</h5>
                                            <span class="d-block m-t-5">use class <code>table</code> inside table element</span>
                                        </div>
                                        <div class="card-block table-border-style">
                                      
                                        <form  id="userForm">
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <select name="type" id="type" class="form-control">
                                                        <option value="0">All</option>
                                                        <option value="custome">Custome</option>
                                                    </select>
                                                </div>

                                                <div class="col-sm-4">
                                                    <input type="date" name="from" id="from" class="form-control">
                                                </div>

                                                <div class="col-sm-4">
                                                    <input type="date" name="to" id="to" class="form-control">
                                                </div>
                                                <button id="addNew" class="btn btn-info  m-3">Add New Transaction</button>
                                            </div>
                                         </form>

                                            <div class="table-responsive" id="print_araa">
                                             <img width="80%" heigth="200px" src="../png.png" style="margin-left:50px;">
                                                <table class="table" id="userTable">
                                                    <thead>
                                                  
                                                    </thead>

                                                  <tbody>
                                                    

                                                  </tbody>

                                                </table>
                                                
                                                <button class="btn btn-success" id="print_statement"><i class="fa fa-print"></i>Print</button>
                                                <button class="btn btn-info" id="export_statement"><i class="fa fa-file"></i>Export</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                           </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
</div>


<?php
include 'fooder.php'
?>

<script src="../js/user_statemrnt.js"></script>