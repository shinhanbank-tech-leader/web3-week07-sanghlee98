// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

/* 1. Vote Storage */
contract Contract {
	enum Choices { Yes, No }

	// TODO: create a vote struct and a public state variable
	struct Vote {
		Choices choice;
		address voter;
	}

	Vote public vote;

	function createVote(Choices choice) external {
		// TODO: create a new vote
		vote.choice = choice;
		vote.voter = msg.sender;
	}
}


/* 2. Vote Memory */
contract Contract {
	enum Choices { Yes, No }

	struct Vote {
		Choices choice;
		address voter;
	}
	
	// TODO: make a new createVote function
	function createVote(Choices _in) external view returns (Vote memory) {
		return Vote(_in, msg.sender);
	}
}


/* 3. Vote Array */
contract Contract {
	enum Choices { Yes, No }
	
	struct Vote {
		Choices choice;
		address voter;
	}
	
	// TODO: create a public state variable: an array of votes
	Vote[] public votes;

	function createVote(Choices choice) external {
		// TODO: add a new vote to the array of votes state variable
		require(!hasVoted(msg.sender));
		votes.push(Vote(choice, msg.sender));
	}

	function hasVoted(address _in) public view returns (bool) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return true;
			}
		}

		return false;
	}

	function findChoice(address _in) external view returns (Choices) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return votes[i].choice;
			}
		}	
	}

	function changeVote(Choices _in) external {
		require(hasVoted(msg.sender));
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == msg.sender) {
				votes[i].choice = _in;
			}
		}		
	}
}


/* 4. Choice Lookup */
contract Contract {
	enum Choices { Yes, No }
	
	struct Vote {
		Choices choice;
		address voter;
	}
	
	// TODO: create a public state variable: an array of votes
	Vote[] public votes;

	function createVote(Choices choice) external {
		// TODO: add a new vote to the array of votes state variable
		require(!hasVoted(msg.sender));
		votes.push(Vote(choice, msg.sender));
	}

	function hasVoted(address _in) public view returns (bool) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return true;
			}
		}

		return false;
	}

	function findChoice(address _in) external view returns (Choices) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return votes[i].choice;
			}
		}	
	}

	function changeVote(Choices _in) external {
		require(hasVoted(msg.sender));
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == msg.sender) {
				votes[i].choice = _in;
			}
		}		
	}
}


/* 5. Single Vote */
contract Contract {
	enum Choices { Yes, No }
	
	struct Vote {
		Choices choice;
		address voter;
	}
	
	// TODO: create a public state variable: an array of votes
	Vote[] public votes;

	function createVote(Choices choice) external {
		// TODO: add a new vote to the array of votes state variable
		require(!hasVoted(msg.sender));
		votes.push(Vote(choice, msg.sender));
	}

	function hasVoted(address _in) public view returns (bool) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return true;
			}
		}

		return false;
	}

	function findChoice(address _in) external view returns (Choices) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return votes[i].choice;
			}
		}	
	}

	function changeVote(Choices _in) external {
		require(hasVoted(msg.sender));
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == msg.sender) {
				votes[i].choice = _in;
			}
		}		
	}
}


/* 6. Change Vote */
contract Contract {
	enum Choices { Yes, No }
	
	struct Vote {
		Choices choice;
		address voter;
	}
	
	// TODO: create a public state variable: an array of votes
	Vote[] public votes;

	function createVote(Choices choice) external {
		// TODO: add a new vote to the array of votes state variable
		require(!hasVoted(msg.sender));
		votes.push(Vote(choice, msg.sender));
	}

	function hasVoted(address _in) public view returns (bool) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return true;
			}
		}

		return false;
	}

	function findChoice(address _in) external view returns (Choices) {
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == _in) {
				return votes[i].choice;
			}
		}	
	}

	function changeVote(Choices _in) external {
		require(hasVoted(msg.sender));
		for (uint256 i = 0; i < votes.length; i++) {
			if (votes[i].voter == msg.sender) {
				votes[i].choice = _in;
			}
		}		
	}
}