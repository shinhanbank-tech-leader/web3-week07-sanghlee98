// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/* 1. Add Member */
contract Contract {
    mapping(address => bool) public members;

    function addMember(address _in) external {
        members[_in] = true;
    }

    function isMember(address _in) external view returns (bool) {
        return members[_in];
    }

    function removeMember(address _in) external {
        members[_in] = false;
    }
}


/* 2. Is Member */
contract Contract {
    mapping(address => bool) public members;

    function addMember(address _in) external {
        members[_in] = true;
    }

    function isMember(address _in) external view returns (bool) {
        return members[_in];
    }

    function removeMember(address _in) external {
        members[_in] = false;
    }
}


/* 3. Remove Member */
contract Contract {
    mapping(address => bool) public members;

    function addMember(address _in) external {
        members[_in] = true;
    }

    function isMember(address _in) external view returns (bool) {
        return members[_in];
    }

    function removeMember(address _in) external {
        members[_in] = false;
    }
}


/* 4. Map Structs */
contract Contract {
	struct User {
		uint balance;
		bool isActive;
	}

	mapping(address => User) public users;

	function createUser() external {
		require(!users[msg.sender].isActive);
		users[msg.sender] = User(100, true);
	}

	function transfer(address _to, uint256 _amt) external {
		require(users[msg.sender].isActive);
		require(users[_to].isActive);
		require(users[msg.sender].balance > _amt);
		users[msg.sender].balance -= _amt;
		users[_to].balance += _amt;
	}
}


/* 5. Map Structs 2 */
contract Contract {
	struct User {
		uint balance;
		bool isActive;
	}

	mapping(address => User) public users;

	function createUser() external {
		require(!users[msg.sender].isActive);
		users[msg.sender] = User(100, true);
	}

	function transfer(address _to, uint256 _amt) external {
		require(users[msg.sender].isActive);
		require(users[_to].isActive);
		require(users[msg.sender].balance > _amt);
		users[msg.sender].balance -= _amt;
		users[_to].balance += _amt;
	}
}


/* 6. Nested Maps */
contract Contract {
	enum ConnectionTypes { 
		Unacquainted,
		Friend,
		Family
	}
	
	// TODO: create a public nested mapping `connections` 
	mapping(address => mapping(address => ConnectionTypes)) public connections;

	function connectWith(address other, ConnectionTypes connectionType) external {
        // TODO: make the connection from msg.sender => other => connectionType
		connections[msg.sender][other] = connectionType;
	}
}