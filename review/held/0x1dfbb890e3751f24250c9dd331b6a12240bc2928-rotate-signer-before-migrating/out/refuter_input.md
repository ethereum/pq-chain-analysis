# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Reward claims stop if the signer key moves its account to real code

Contract: EtherWithdraw 0x1dfbb890e3751f24250c9dd331b6a12240bc2928
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x20562d27198b52ac6085949cf6bb589816aa9184#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can replace the signer first.

What happens: This contract pays ETH rewards to a caller who shows a signature of one stored signer key over the caller, amount and nonce. If that key's account takes real code, every claim fails; an EIP-7702 delegation keeps working. Claims are switched on, and the contract holds no ETH.

What the team can do: Replace the signer with setSigner before the signer key's account moves to real code.

Evidence:
- [claimRewards](https://etherscan.io/address/0x20562d27198b52ac6085949cf6bb589816aa9184#code) recovers the signature with ecrecover and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x7ddfde7054739f3336debd4f73eb8ccc4c666faf) can replace the signer with setSigner and take the ETH out with withdraw.

# Sentences of What happens

- what-1: This contract pays ETH rewards to a caller who shows a signature of one stored signer key over the caller, amount and nonce.  (checks: ecdsa, claim, signer)
- what-2: If that key's account takes real code, every claim fails; an EIP-7702 delegation keeps working.  (checks: ecdsa, signer-eoa)
- what-3: Claims are switched on, and the contract holds no ETH.  (checks: active, eth)

# Other parts and their checks

- evidence-1: checks ecdsa, claim
- evidence-2: checks setsigner, owner, owner-live, withdraw
- justification: checks ecdsa, setsigner, owner
- action: checks setsigner, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the recovered address must equal the stored signer
    {"source": "0x20562d27198b52ac6085949cf6bb589816aa9184", "file": "EtherWithdraw.sol", "line": 76, "has": "return ecrecover(message, v, r, s) == signer;"}
    found: EtherWithdraw.sol lines 76-76: return ecrecover(message, v, r, s) == signer;
- [ok] claim: claimRewards checks the signature over caller, value, nonce and chain id, then pays the caller
    {"source": "0x20562d27198b52ac6085949cf6bb589816aa9184", "file": "EtherWithdraw.sol", "lines": [39, 56], "has": "payable(msg.sender).transfer(value);"}
    found: EtherWithdraw.sol lines 39-56: require( !evidenceUsed[keccak256(evidence)] && _validate( keccak256( abi.encodePacked( msg.sender, value, nonce, block.c
- [ok] setsigner: the owner can replace the signer
    {"source": "0x20562d27198b52ac6085949cf6bb589816aa9184", "file": "EtherWithdraw.sol", "lines": [23, 25], "has": "function setSigner(address _signer) public onlyOwner {"}
    found: EtherWithdraw.sol lines 23-25: function setSigner(address _signer) public onlyOwner { signer = _signer; }
- [ok] withdraw: the owner can withdraw the whole ETH balance
    {"source": "0x20562d27198b52ac6085949cf6bb589816aa9184", "file": "EtherWithdraw.sol", "lines": [59, 61], "has": "receiver.transfer(address(this).balance);"}
    found: EtherWithdraw.sol lines 59-61: function withdraw(address payable receiver) public onlyOwner { receiver.transfer(address(this).balance); }
- [ok] signer: the stored signer at the block
    {"call": "0x1dfbb890e3751f24250c9dd331b6a12240bc2928", "fn": "signer()(address)", "is": "0xa6a43f14e83ea4c34407265848f2099460954888"}
    found: 0xa6a43f14e83ea4c34407265848f2099460954888
- [ok] signer-eoa: the signer account has no code today
    {"code": "0xa6a43f14e83ea4c34407265848f2099460954888", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner that can call setSigner and withdraw
    {"call": "0x1dfbb890e3751f24250c9dd331b6a12240bc2928", "fn": "owner()(address)", "is": "0x7ddfde7054739f3336debd4f73eb8ccc4c666faf"}
    found: 0x7ddfde7054739f3336debd4f73eb8ccc4c666faf
- [ok] owner-live: the owner account has sent 41 transactions
    {"nonce": "0x7ddfde7054739f3336debd4f73eb8ccc4c666faf", "is": 41}
    found: 41
- [ok] active: claims are switched on
    {"call": "0x1dfbb890e3751f24250c9dd331b6a12240bc2928", "fn": "active()(bool)", "is": true}
    found: True
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1dfbb890e3751f24250c9dd331b6a12240bc2928"], "is": 0}
    found: 0
