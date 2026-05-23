// Solidity Security Best Practices
// By Luis Rodriguez - CTO @Vibedesk.dev
// Medium: https://medium.com/@luisrodriguezweb3
// LinkedIn: https://LinkedIn.com/in/luisrodriguezweb3

pragma solidity ^0.8.0;

// ============================================
// BEST PRACTICES FOR SECURE SOLIDITY CODE
// ============================================

// 1. USE CHECKS-EFFECTS-INTERACTIONS PATTERN
contract GoodPattern {
    mapping(address => uint256) balances;
    
    function withdraw(uint256 amount) external {
        // CHECKS: Verify conditions
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        // EFFECTS: Update state
        balances[msg.sender] -= amount;
        
        // INTERACTIONS: External calls last
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
    }
}

// 2. USE REENTRANCY GUARDS
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

contract SafeContract is ReentrancyGuard {
    function criticalFunction() external nonReentrant {
        // This function is protected from reentrancy attacks
    }
}

// 3. USE SAFE MATH (or Solidity 0.8+)
contract SafeMath {
    // Solidity 0.8+ has built-in overflow/underflow protection
    function add(uint256 a, uint256 b) internal pure returns (uint256) {
        return a + b; // Safe in 0.8+
    }
}

// 4. EXPLICIT VISIBILITY
contract ExplicitVisibility {
    // Good: Explicit visibility
    function publicFunction() public view returns (uint256) {
        return 42;
    }
    
    function internalFunction() internal pure returns (uint256) {
        return 42;
    }
}

// 5. USE EVENTS FOR CRITICAL OPERATIONS
contract GoodEvents {
    event Transfer(address indexed from, address indexed to, uint256 amount);
    event Approval(address indexed owner, address indexed spender, uint256 amount);
    
    function transfer(address to, uint256 amount) external {
        // ... transfer logic ...
        emit Transfer(msg.sender, to, amount);
    }
}

// 6. VALIDATE EXTERNAL CALLS
contract ValidateExternalCalls {
    function callExternalContract(address target) external {
        // Good: Check contract exists
        require(target.code.length > 0, "Not a contract");
        
        // Good: Check return value
        (bool success, bytes memory data) = target.call(
            abi.encodeWithSignature("someFunction()")
        );
        require(success, "Call failed");
    }
}

// 7. USE MODIFIERS FOR ACCESS CONTROL
contract AccessControl {
    address owner;
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }
    
    function criticalFunction() external onlyOwner {
        // Only owner can call this
    }
}

// 8. AVOID DELEGATECALL UNLESS NECESSARY
contract AvoidDelegateCall {
    // Good: Use regular call instead
    function safeCall(address target, bytes memory data) external {
        (bool success, ) = target.call(data);
        require(success, "Call failed");
    }
}

// 9. INITIALIZE STATE PROPERLY
contract ProperInitialization {
    address owner;
    uint256 initialized;
    
    constructor() {
        owner = msg.sender;
        initialized = 1;
    }
    
    modifier onlyOnce() {
        require(initialized == 0, "Already initialized");
        _;
        initialized = 1;
    }
}

// 10. USE PULL OVER PUSH FOR PAYMENTS
contract PullOverPush {
    mapping(address => uint256) balances;
    
    // Good: Pull pattern (safer)
    function withdrawFunds() external {
        uint256 amount = balances[msg.sender];
        require(amount > 0, "No funds");
        
        balances[msg.sender] = 0;
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
    }
}

// For professional audits: https://LinkedIn.com/in/luisrodriguezweb3
// Read more: https://medium.com/@luisrodriguezweb3
