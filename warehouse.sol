// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Warehouse {

error OnlyAdmin();
error NotEnoughItems();
error ItemsIsNotExists();

address admin;
uint256 countItems;

constructor () {
    admin = msg.sender;
}

struct Item {
   string name;
   uint256 count;
   bool exists;
}

mapping (uint256 => Item) Items;

modifier OnlyAdminUse{
    if (msg.sender != admin){
        revert OnlyAdmin();
    }
    _;
}


function addItem (string memory _name , uint256 _count, uint256 _id) public OnlyAdminUse{

if (Items[_id].exists){

    Items[_id].count += _count;
}
else{
    Items[_id].name = _name;
    Items[_id].count = _count;
    Items[_id].exists = true;
    countItems++;
}

}

function sellItem (uint256 _id, uint256 _count) public OnlyAdminUse{
   if (!Items[_id].exists) {
        revert ItemsIsNotExists();
    }

    if (Items[_id].count < _count) {
        revert NotEnoughItems();
    }

    Items[_id].count -= _count;

}

function getItem (uint256 _id) public view returns (string memory, uint256){

Item storage currentItem = Items[_id];

require(currentItem.exists, ItemsIsNotExists());

return (currentItem.name, currentItem.count);

}

}