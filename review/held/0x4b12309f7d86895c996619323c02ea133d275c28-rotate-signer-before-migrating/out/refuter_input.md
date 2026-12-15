# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Brighter vault's PnL signer must rotate its key before moving to real code

Contract: unnamed 0x4b12309f7d86895c996619323c02ea133d275c28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x4b12309f7d86895c996619323c02ea133d275c28#code)

Why this severity: Breaks only if the signer account moves to real code; the owner can set a new signer first.

What happens: This Brighter vault settles an epoch only with a profit-and-loss report signed by its stored PnL signer, an ordinary account that is also its owner and bot. If that account takes real code, the report stops verifying; an EIP-7702 delegation keeps working.

What the team can do: Set a new PnL signer with setTradingPnlSigner before moving the owner and signer account to real code.

Evidence:
- [The vault's code](https://etherscan.io/address/0x0b502e1f8c7a342e09ff360e610f622b433b9028#code) recovers the report's signer with ECDSA and reverts unless it equals the stored PnL signer.
- [The vault](https://etherscan.io/address/0x4b12309f7d86895c996619323c02ea133d275c28#readProxyContract) names one ordinary account as its owner, PnL signer and bot.

# Sentences of What happens

- what-1: This Brighter vault settles an epoch only with a profit-and-loss report signed by its stored PnL signer, an ordinary account that is also its owner and bot.  (checks: sel-settle, bot-gate, recover, compare, signer, owner, bot, eoa, name)
- what-2: If that account takes real code, the report stops verifying; an EIP-7702 delegation keeps working.  (checks: recover, compare, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks sel-settle, recover, compare
- evidence-2: checks owner, signer, bot, eoa
- justification: checks compare, setter, setter-store, owner-gate, owner
- action: checks setter, setter-store, owner-gate, owner, signer
- whose (operator): checks shares-owner, supply, pending-owner, held
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] sel-settle: the dispatcher routes selector 0x0017eab8, settleEpoch(uint256,uint256,bytes), to its code
    {"bytecode": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "has": "6217eab81461042357"}
    found: present in 19,456 bytes
- [ok] bot-gate: settleEpoch starts by comparing the caller with the bot in slot 0, else the owner
    {"bytecode": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "has": "5b5f546001600160a01b03163314801590610d8f"}
    found: present in 19,456 bytes
- [ok] recover: the code calls the ECDSA recovery precompile at address 1 with all remaining gas
    {"bytecode": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 19,456 bytes
- [ok] compare: the recovered address must equal the PnL signer in slot 1, else the call reverts
    {"bytecode": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "has": "5b6001549091506001600160a01b03808316911614612c8f576040516310c74b03"}
    found: present in 19,456 bytes
- [ok] no-1271: the code never asks a signer with code through ERC-1271
    {"selector": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code has no legacy ERC-1271 check either
    {"bytecode": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "has": "20c13b0b", "absent": true}
    found: absent in 19,456 bytes
- [ok] setter: the code has a function to replace the PnL signer
    {"selector": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "fn": "setTradingPnlSigner(address)"}
    found: 0xa856ee74 present
- [ok] setter-store: setTradingPnlSigner runs the owner check, refuses the zero address and writes slot 1
    {"bytecode": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "has": "5b61237d613349565b6001600160a01b0381166123a45760405163e6c4247b60e01b815260040160405180910390fd5b600180546001600160a01b031916"}
    found: present in 19,456 bytes
- [ok] owner-gate: the owner check compares the caller with the stored owner
    {"bytecode": "0x0b502e1f8c7a342e09ff360e610f622b433b9028", "has": "5b336133526122a0565b6001600160a01b031614611b205760405163118cdaa7"}
    found: present in 19,456 bytes
- [ok] owner: the vault's owner is 0x6861...392d
    {"call": "0x4b12309f7d86895c996619323c02ea133d275c28", "fn": "owner()(address)", "is": "0x686103772635b9930529b4525685b1b2898c392d"}
    found: 0x686103772635b9930529b4525685b1b2898c392d
- [ok] signer: the PnL signer in slot 1 is the same account
    {"storage": "0x4b12309f7d86895c996619323c02ea133d275c28", "slot": "0x1", "is": "0x000000000000000000000000686103772635b9930529b4525685b1b2898c392d"}
    found: 0x000000000000000000000000686103772635b9930529b4525685b1b2898c392d
- [ok] bot: the bot is the same account
    {"call": "0x4b12309f7d86895c996619323c02ea133d275c28", "fn": "getBotAddress()(address)", "is": "0x686103772635b9930529b4525685b1b2898c392d"}
    found: 0x686103772635b9930529b4525685b1b2898c392d
- [ok] eoa: that account has no code at the block
    {"code": "0x686103772635b9930529b4525685b1b2898c392d", "is": "empty"}
    found: empty, 0 bytes
- [ok] name: the vault calls itself Brighter Vault
    {"call": "0x4b12309f7d86895c996619323c02ea133d275c28", "fn": "name()(string)", "is": "Brighter Vault"}
    found: Brighter Vault
- [ok] shares-owner: the owner holds 5e18 shares
    {"call": "0x4b12309f7d86895c996619323c02ea133d275c28", "fn": "balanceOf(address)(uint256)", "args": ["0x686103772635b9930529b4525685b1b2898c392d"], "is": "5000000000000000000"}
    found: 5000000000000000000
- [ok] supply: 5e18 shares exist, all the owner's
    {"call": "0x4b12309f7d86895c996619323c02ea133d275c28", "fn": "totalSupply()(uint256)", "is": "5000000000000000000"}
    found: 5000000000000000000
- [ok] pending-owner: the owner's pending deposit in epoch 1 is 10 USDb
    {"call": "0x4b12309f7d86895c996619323c02ea133d275c28", "fn": "userDepositInEpoch(uint256,address)(uint256)", "args": ["1", "0x686103772635b9930529b4525685b1b2898c392d"], "is": "10000000000000000000"}
    found: 10000000000000000000
- [ok] held: the vault holds 15 USDb, its 5 settled plus the owner's 10 pending
    {"call": "0x8cd35885dfa008f9de79e1f4439895f5bc136942", "fn": "balanceOf(address)(uint256)", "args": ["0x4b12309f7d86895c996619323c02ea133d275c28"], "is": "15000000000000000000"}
    found: 15000000000000000000
