// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/* 1. Fixed Sum */
contract Contract {
    function sum(uint256[5] memory _in) external pure returns (uint256) {
        uint256 ans = 0;
        for(uint i = 0; i < 5; i++) {
            ans += _in[i];
        }
        return ans;
    }
}


/* 2. Dynamic Sum */
contract Contract {
    function sum(uint256[] memory _in) external pure returns (uint256) {
        uint256 ans = 0;
        for(uint i = 0; i < _in.length; i++) {
            ans += _in[i];
        }
        return ans;
    }
}


/* 3. Filter to Storage */
contract Contract {
    uint256[] public evenNumbers;
    
    function filterEven(uint256[] memory _in) external {
        for (uint256 i = 0; i < _in.length; i++) {
            if (_in[i] % 2 == 0) {
                evenNumbers.push(_in[i]);
            }
        }
    }
}


/* 4. Filter to Memory */
contract Contract {
    function filterEven(uint256[] memory _in) external pure returns (uint256[] memory) {
        uint256 sizez = 0;
        for (uint256 i = 0; i < _in.length; i++) {
            if (_in[i] % 2 == 0) {
                sizez++;
            }
        }

        uint256[] memory tmp = new uint256[] (sizez);
        uint256 index = 0;
        for (uint256 i = 0; i < _in.length; i++) {
            if (_in[i] % 2 == 0) {
                tmp[index] = _in[i];
                index++;
            }
        }

        return tmp;
    }
}


/* 5. Stack Club 1 */
contract StackClub {
    address[] members;

    constructor() {
        members.push(msg.sender);
    }

    function addMember(address _in) external {
        require(isMember(msg.sender));
        members.push(_in);
    } 

    function isMember(address _in) public view returns (bool) {
        for (uint256 i = 0; i < members.length; i++) {
            if (members[i] == _in) {
                return true;
            }
        }

        return false;
    }

    function removeLastMember() public {
        require(isMember(msg.sender));
        members.pop();
    }
}


/* 6. Stack Club 2 */
contract StackClub {
    address[] members;

    constructor() {
        members.push(msg.sender);
    }

    function addMember(address _in) external {
        require(isMember(msg.sender));
        members.push(_in);
    } 

    function isMember(address _in) public view returns (bool) {
        for (uint256 i = 0; i < members.length; i++) {
            if (members[i] == _in) {
                return true;
            }
        }

        return false;
    }

    function removeLastMember() public {
        require(isMember(msg.sender));
        members.pop();
    }
}