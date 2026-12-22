---
id: timedsignedtransfer-68cff5ae-fixed-signer
format: 2
title: Token transfers stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the user sends the call, so the signer cannot
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  name: TimedSignedTransfer
  code: verified
  code_url: https://etherscan.io/address/0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a replacement contract with a new signer before the signer's account takes real code.
evidence_level: source
checks:
- id: signer-decl
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  line: 9
  has: address public immutable signer;
  says: the trusted signer is an immutable address declared in the code
  for:
  - action
  - evidence-1
  - what
- id: constructor
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  lines:
  - 31
  - 32
  has: signer = _signer;
  says: the constructor sets the signer; no other function assigns it
  for:
  - action
  - evidence-1
  - what
- id: signer-call
  call: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: signer()(address)
  is: '0x5080504a395a8525a38c61ba4889768071c14cc9'
  says: signer() returns 0x5080504a395a8525a38c61ba4889768071c14cc9 at the block
  for:
  - what
- id: tokens-call
  call: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: getAllowedTokens()(address[])
  is:
  - '0x510975eda48a97e0ca228dd04d1217292487bea6'
  says: the allowed-token list holds only GXE at the block
  for:
  - evidence-2
  - what
- id: caller
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  line: 50
  has: require(msg.sender == from_wallet_address, "caller must be sender");
  says: only the wallet whose tokens move can send the call
  for:
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  line: 51
  has: require(block.timestamp <= timestamp, "expired");
  says: the call checks the expiry timestamp carried in the signed data
  for:
  - notes
- id: allowed
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  line: 52
  has: require(allowedTokens[token_address], "token not allowed");
  says: only tokens listed in the constructor are accepted
  for:
  - evidence-2
  - what
- id: hash
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  line: 58
  has: bytes32 hash = keccak256(abi.encodePacked(block.chainid, tenant_id, signer, transaction_id, amount, timestamp,
    token_address, from_wallet_address, to_wallet_address));
  says: the signed hash binds chain, signer, token, amount, expiry, sender and recipient
  for:
  - evidence-2
  - what
- id: recover
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  line: 60
  has: require(ECDSA.recover(ethSignedHash, signature) == signer, "invalid signature");
  says: the signature is recovered with ECDSA and must equal the fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: used
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  lines:
  - 55
  - 56
  has: require(!usedProductHash[productHash], "transaction_id already used");
  says: each transaction_id can be used once
  for:
  - notes
- id: mark
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  line: 63
  has: usedProductHash[productHash] = true;
  says: the transfer marks its transaction_id used before moving tokens
  for:
  - notes
- id: transfer
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  lines:
  - 65
  - 66
  has: require(token.transferFrom(from_wallet_address, to_wallet_address, amount), "transfer failed");
  says: on a valid signature the caller's tokens move to the recipient named in the signed data
  for:
  - evidence-2
  - what
- id: views
  source: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  file: contracts/TimedSignedTransfer.sol
  lines:
  - 71
  - 78
  has: function getAllowedTokens() external view returns (address[] memory) {
  says: getSigner and getAllowedTokens are the only other functions and both are views
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-1
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch needs the signer's own code to run first in the transaction
  for:
  - justification
  - what
- id: signer-code
  code: '0x5080504a395a8525a38c61ba4889768071c14cc9'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x5080504a395a8525a38c61ba4889768071c14cc9'
  is: 1
  says: the signer account has sent one transaction and is presumed live
  for:
  - evidence-3
- id: signer-cannot-call
  call: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: transferWithPermit(address,address,address,uint256,uint256,string,uint256,bytes)
  args:
  - '0x510975eda48a97e0ca228dd04d1217292487bea6'
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - 1
  - 2000000000
  - x
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x5080504a395a8525a38c61ba4889768071c14cc9'
  reverts_with: caller must be sender
  says: a call from the signer for another wallet's tokens reverts as not the sender
  for:
  - evidence-3
  - justification
  - what
- id: user-reaches-check
  call: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: transferWithPermit(address,address,address,uint256,uint256,string,uint256,bytes)
  args:
  - '0x510975eda48a97e0ca228dd04d1217292487bea6'
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - 1
  - 2000000000
  - x
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: invalid signature
  says: the token's owner reaches the signature check, where a dummy signature fails
  for:
  - what
- id: no-setsigner
  selector: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner selector
  for:
  - action
- id: no-upgrade
  selector: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - action
- id: no-1271
  bytecode: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-owner
  selector: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: owner()
  absent: true
  says: the runtime code has no owner getter
  for:
  - notes
- id: no-pause
  selector: '0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c'
  fn: paused()
  absent: true
  says: the runtime code has no paused selector
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-68cff5ae, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: TimedSignedTransfer: transferWithSignature recovers the signer with ECDSA over the transfer
    and requires msg.sender == from_wallet_address (line 50), so only the token owner sends the checking call; the
    signer''s own call reverts, and the contract never calls the signer, so its account cannot run first to vouch:
    PQ-17 INFORMATIONAL migration notice, impact liveness, unfixed no-vouch under the lead''s interim on #209. The
    signer 0x5080...4cc9 is immutable, set only in the constructor; no setter, owner, pause, upgrade or ERC-1271
    selector; it has no code and nonce 1 at the block, allowed token GXE, and the contract holds no ETH. Fix: deploy
    a new contract with a replaceable signer before the signer account takes real code. Refuter r-68cff5ae agreed;
    no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithPermit requires the caller to be the token wallet and recovers the fixed signer; the user sends it and the signer cannot vouch (no-vouch); no setter or upgrade; no other card covers it."
  claims: "8326e006f508b3e444e142b9287fdd1a68b60c1f4b5670e0481de9516fc6e47a"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The caller submits the signature and loses the transfer; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "c7a832930a89153e5ee9ca251a5a591e61701ae2287be714103e52e8f13aa900"
related: []
---

## What happens

This contract moves an allowed token for its caller on a signature from a signer fixed in the code. With real code at the signer, recovery returns nothing and the caller loses the transfer; the signer does not lose. The user sends the call, so the signer cannot vouch.

## Evidence

- [transferWithPermit](https://etherscan.io/address/0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c#code) requires the caller to be the wallet whose tokens move, then compares the ECDSA recovery with the signer fixed in the constructor; an EIP-7702 delegation still recovers.
- [The contract](https://etherscan.io/address/0x68cff5ae0ed4a9d2be48ae0cf805db541c59cb6c#code) moves the caller's allowed token to the recipient named in the signed data and never calls the signer's account.
- [The signer](https://etherscan.io/address/0x5080504a395a8525a38c61ba4889768071c14cc9) has no code and one transaction at the block; its call for another wallet reverts, so it cannot send a user's transfer.

## Reviewer notes

### Mechanism

TimedSignedTransfer declares signer as an immutable address (line 9) set only in the constructor (lines 31-32). transferWithPermit (lines 40-68) requires msg.sender == from_wallet_address (line 50), block.timestamp <= timestamp (line 51), allowedTokens[token_address] (line 52) and an unused keccak256(transaction_id) (lines 55-56, 63); hashes the chain, signer, transaction id, amount, expiry, token and both wallets (line 58), makes an eth-signed hash (line 59) and requires ECDSA.recover(ethSignedHash, signature) == signer (line 60). On a match it calls token.transferFrom(from_wallet_address, to_wallet_address, amount) (line 66). Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so ECDSA.recover reverts (ECDSA.sol 148-153) and every transfer fails for that signer. The caller loses the transfer and the signer does not lose. The caller is the wallet whose tokens move, not the signer for a user's transfer (line 50), and the only external call is transferFrom (line 66), so nothing calls the signer first to vouch. No function replaces signer (immutable; no setter or upgrade selector); there is no owner or pause. At the block signer() is 0x5080504a395a8525a38c61ba4889768071c14cc9 (no code, nonce 1), and getAllowedTokens() lists only GXE. Activity is not established: no use leads and no log scan was run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the only signature check is ECDSA.recover (line 60), and the runtime code has no 0x1626ba7e selector.
- Ruled out: a setter or upgrade for signer: signer is immutable (line 9) and set only in the constructor (line 32); no setSigner or upgradeTo selector in the runtime code.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol 148).
- Ruled out: PQ-15: the signature is checked in the same call that transfers the tokens; nothing is stored for a later check.
- Ruled out: a direct path: transferWithPermit is the only function that moves tokens (line 40); getSigner and getAllowedTokens are views (lines 71-78).
- Ruled out: a dormant path: no pause, cap or contract-level expiry; only the per-call timestamp in the signed data (line 51).
- Ruled out: a replay: the dossier has no replay or transaction for this address.
- Ruled out: a signer with code today: the signer has no code and nonce 1 at the block, so the key is presumed live.
- Ruled out: the interim no-vouch reading: the user whose transfer fails loses the transfer and the signer does not lose; third-party holds (#3442, #3437; #4368).
- Ruled out: a signer that can send the call: the caller must be from_wallet_address (line 50); the signer's call for another wallet reverts 'caller must be sender'.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
