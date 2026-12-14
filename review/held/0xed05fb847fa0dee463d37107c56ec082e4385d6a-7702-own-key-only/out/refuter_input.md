# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account logic that checks a signature against the account itself

Contract: StealthReceiver 0xed05fb847fa0dee463d37107c56ec082e4385d6a
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xed05fb847fa0dee463d37107c56ec082e4385d6a#code)

Why this severity: The signed claim must recover to the account running the code; no ERC-1271 selector is in the code.

What happens: StealthReceiver's claimETH and claimERC20 pay out only if the signature recovers to the address running the code. An account given this delegation accepts its own key's signature and refuses another key's.

What the team can do: Sweep with the account's own key signature before moving an account that runs this code to real code.

Evidence:
- [claimETH](https://etherscan.io/address/0xed05fb847fa0dee463d37107c56ec082e4385d6a#code) compares the recovered signer with the account itself.

# Sentences of What happens

- what-1: StealthReceiver's claimETH and claimERC20 pay out only if the signature recovers to the address running the code.  (checks: name, claimeth, claimerc20)
- what-2: An account given this delegation accepts its own key's signature and refuses another key's.  (checks: diff-own, diff-other)

# Other parts and their checks

- evidence-1: checks claimeth
- justification: checks claimeth, erc1271
- action: checks claimeth, claimerc20, diff-own
- pattern PQ-20, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "StealthReceiver"}

# The author's checks, as run

- [ok] name: the contract is named StealthReceiver
    {"source": "0xed05fb847fa0dee463d37107c56ec082e4385d6a", "file": "StealthReceiver.sol", "line": 53, "has": "contract StealthReceiver is"}
    found: src/modules/StealthReceiver.sol lines 53-53: contract StealthReceiver is IERC7579Fallback {
- [ok] claimeth: claimETH reverts unless the recovered signer is the account itself
    {"source": "0xed05fb847fa0dee463d37107c56ec082e4385d6a", "file": "StealthReceiver.sol", "lines": [250, 253], "has": "address signer = _recoverSigner(claimHash, signature); if (signer != stealthAddress) { revert InvalidSignature(); }"}
    found: src/modules/StealthReceiver.sol lines 250-253: address signer = _recoverSigner(claimHash, signature); if (signer != stealthAddress) { revert InvalidSignature(); }
- [ok] claimerc20: claimERC20 reverts unless the recovered signer is the account itself
    {"source": "0xed05fb847fa0dee463d37107c56ec082e4385d6a", "file": "StealthReceiver.sol", "lines": [279, 282], "has": "address signer = _recoverSigner(claimHash, signature); if (signer != stealthAddress) { revert InvalidSignature(); }"}
    found: src/modules/StealthReceiver.sol lines 279-282: address signer = _recoverSigner(claimHash, signature); if (signer != stealthAddress) { revert InvalidSignature(); }
- [ok] erc1271: the code has no ERC-1271 selector
    {"fn": "isValidSignature(bytes32,bytes)", "absent": true, "selector": "0xed05fb847fa0dee463d37107c56ec082e4385d6a"}
    found: 0x1626ba7e absent
- [ok] diff-own: an account given the delegation accepts its own key's signature
    {"call": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "data": "0x082e678b00000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d509942c6c35c77c833d744a0de9c545e98ac8784b12dc6e533ea781838ff9a569267a29f0a61fcd43b4b14f4ab0f2339d3cc32a114ac065fe666336b60a57261c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x70997970c51812dc3a010c7d01b50e0d17dc79c8": {"code": "0xef0100ed05fb847fa0dee463d37107c56ec082e4385d6a"}}, "is": "0x"}
    found: 0x
- [ok] diff-other: the same call with another key's signature reverts with InvalidSignature
    {"call": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "data": "0x082e678b00000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004177bbb265a3978f2be405cbc0b50751a42937519525d3c0c14adf5182a7c8f2216264a34b3df4386008db2f0239ec9a551884a868046435b204a846077e892d1b1c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x70997970c51812dc3a010c7d01b50e0d17dc79c8": {"code": "0xef0100ed05fb847fa0dee463d37107c56ec082e4385d6a"}}, "reverts_with": "0x8baa579f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x8baa579f'})
