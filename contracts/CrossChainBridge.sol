    // SPDX-License-Identifier: MIT
    pragma solidity ^0.8.20;

    import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
    import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

    contract WrappedToken is ERC20 {
        address public bridge;

        constructor(string memory name, string memory symbol) ERC20(name, symbol) {
            bridge = msg.sender;
        }

        function mint(address to, uint amount) external {
            require(msg.sender == bridge, "Only bridge can mint");
            _mint(to, amount);
        }

        function burn(address from, uint amount) external {
            require(msg.sender == bridge, "Only bridge can burn");
            _burn(from, amount);
        }
    }

    contract CrossChainBridge {
        IERC20 public originalToken; // Token to lock on source chain
        WrappedToken public wrappedToken; // Token to mint on destination chain
        address public admin;

        mapping(address => uint) public lockedAmounts;

        constructor(address _originalToken, string memory wrappedName, string memory wrappedSymbol) {
            originalToken = IERC20(_originalToken);
            wrappedToken = new WrappedToken(wrappedName, wrappedSymbol);
            admin = msg.sender;
        }

        // Lock tokens on source chain
        function lock(uint amount) external {
            require(amount > 0, "Amount > 0");
            originalToken.transferFrom(msg.sender, address(this), amount);
            lockedAmounts[msg.sender] += amount;
        }

        // Mint wrapped tokens on destination chain
        function mintWrapped(address to, uint amount) external {
            require(msg.sender == admin, "Only admin can mint"); // in real bridge, use off-chain validator
            wrappedToken.mint(to, amount);
        }

        // Burn wrapped tokens to redeem original
        function burnWrapped(uint amount) external {
            wrappedToken.burn(msg.sender, amount);
            originalToken.transfer(msg.sender, amount);
            lockedAmounts[msg.sender] -= amount;
        }
    }



