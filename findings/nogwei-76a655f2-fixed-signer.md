---
id: nogwei-76a655f2-fixed-signer
format: 2
title: NOGWEI claims stop if the fixed signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; nothing replaces the key, and claimants cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  name: NOGWEI
  code: verified
  code_url: https://etherscan.io/address/0x76a655f27c3860513647fdca85b0474f59bc4148#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code; before moving it, have claimants submit any remaining claims,
  as no function replaces the signer.
evidence_level: source
checks:
- id: token-src
  source: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  file: NOGWEI.sol
  line: 7
  has: contract NOGWEI is ERC20, ERC20Burnable
  says: the verified contract is NOGWEI, an ERC-20 token
  for:
  - what
- id: signer-src
  source: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  file: NOGWEI.sol
  line: 10
  has: address immutable private signer = 0xc0689D9B5d4BE02e99cC44030A31c92cb5C3C9CC;
  says: the signer is an immutable set at deployment
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-const
  bytecode: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  has: 7f000000000000000000000000c0689d9b5d4be02e99cc44030a31c92cb5c3c9cc
  says: the runtime code embeds the signer as a PUSH32 constant
  for:
  - evidence-1
  - justification
  - what
- id: claim-src
  source: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  file: NOGWEI.sol
  lines:
  - 15
  - 23
  has: require(ecrecover(messageSig, v, r, s) == signer, "invalid signature");
  says: claim recovers the signature with ecrecover and requires it to equal the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash-src
  source: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  file: NOGWEI.sol
  line: 19
  has: bytes32 messageSig = keccak256(abi.encode(msg.sender, amount));
  says: the signed message names the caller and the amount
  for:
  - what
- id: mint-src
  source: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  file: NOGWEI.sol
  line: 22
  has: _mint(msg.sender, amount);
  says: a passing claim mints the amount to the caller
  for:
  - evidence-1
  - what
- id: claim-sel
  selector: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  fn: claim(uint256,uint8,bytes32,bytes32)
  says: the claim function is in the runtime code
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xc0689d9b5d4be02e99cc44030a31c92cb5c3c9cc'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xc0689d9b5d4be02e99cc44030a31c92cb5c3c9cc'
  is: 0
  says: the signer account has never sent a transaction; its key is presumed live
  for:
  - notes
- id: no-set-signer
  selector: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
- id: claim-reverts
  call: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  fn: claim(uint256,uint8,bytes32,bytes32)
  args:
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: invalid signature
  says: a claim with a bad signature reverts at the block
  for:
  - evidence-3
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; a
    7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76a655f27c3860513647fdca85b0474f59bc4148'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: self-bal
  call: '0x76a655f27c3860513647fdca85b0474f59bc4148'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76a655f27c3860513647fdca85b0474f59bc4148'
  is: 0
  says: the contract holds none of its own tokens at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76a655f2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''before moving it, have the signer sign any remaining claims'' does not save them —
    ecrecover checks the signer''s account code when claim() is submitted, so claims signed before the move still
    revert after the signer''s account takes real code; the action should say to have remaining claims submitted
    (settled) before moving the signer account. (the card was edited after this answer)'
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NOGWEI is an ERC-20 whose claim(amount, v, r, s) mints to msg.sender only on a signature recovering
    to the immutable signer 0xc0689D9B (NOGWEI.sol lines 10, 15-23); no setter, upgrade or ERC-1271 path, and the
    signer has no code and nonce 0 at the block. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: the claimant
    sends claim, cannot make the signer''s account vouch, and the signer loses nothing. The contract holds $0. Reader
    correction after the refuter''s objection: the action now says to have claimants submit remaining claims before
    the signer account moves, since a claim signed earlier still reverts once the signer has real code; no other
    text changed.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim mints only on a signature recovering to the immutable signer 0xc0689D9B; the claimant sends claim and cannot make it vouch; unfixed third-party; $0 held."
  claims: "056870d12e39fcc6a389590d08dd27f2af8f7f7fa613aca77c28688621e6822f"
related: []
---

## What happens

NOGWEI's claim mints tokens to the caller on its fixed signer's signature. The signer is immutable with no setter; its account is an EOA. If it takes real code, claimants lose their mints: the claimant sends the call, cannot make it vouch, and warming does not help. EIP-7702 delegations still work.

## Evidence

- [claim](https://etherscan.io/address/0x76a655f27c3860513647fdca85b0474f59bc4148#code) recovers the signature with ecrecover, requires it to equal the immutable signer, and mints to the caller.
- The signer [0xc068…C9CC](https://etherscan.io/address/0xc0689d9b5d4be02e99cc44030a31c92cb5c3c9cc) has no code at the block; the contract is not a proxy and has no function to replace the signer.
- A [claim](https://etherscan.io/address/0x76a655f27c3860513647fdca85b0474f59bc4148#code) with a bad signature reverts at the block; an EIP-7702 delegation still recovers under the amended EIP-8151.

## Reviewer notes

### Mechanism

claim (NOGWEI.sol 15-23) requires claimed[msg.sender] == false (16), sets it true (17), computes messageSig = keccak256(abi.encode(msg.sender, amount)) (19), requires ecrecover(messageSig, v, r, s) == signer (20), and _mint(msg.sender, amount) (22). signer is declared immutable at line 10 as 0xc0689D9B5d4BE02e99cC44030A31c92cb5C3C9CC and embedded in the runtime code as a PUSH32 constant; the contract is not a proxy and has no setter or upgrade function. ecrecover is the Solidity builtin: the runtime code STATICCALLs precompile 0x01 with GAS (all gas), so no fixed gas amount. Under EIP-8151, ecrecover returns empty for an account with real code unless its own code vouched in the same transaction; the claimant sends claim and the signer is not called before the check, so a signer with real code makes every claim revert 'invalid signature'. At the block the signer account has no code and nonce 0 (presumed live); an EIP-7702 delegation still recovers. The signer loses nothing and claimants lose their unclaimed mints; the signer cannot be replaced in this contract and the claimant cannot make it vouch: unfixed third-party. The ERC-20 _transfer (25-35) sends 5% of each transfer to nftMachine 0xaa9772d31476E85FedD1099E40dD2Ff5DEE214ff (an EIP-7702 delegation at the block); it does not touch claim.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: claim calls only ecrecover and the runtime code has no 1626ba7e selector.
- Ruled out: A setter or upgrade for the signer: signer is immutable (NOGWEI.sol line 10); the runtime code has no setSigner or upgradeTo selector, and the contract is not a proxy (no DELEGATECALL).
- Ruled out: A fixed gas amount on the recovery (PQ-14): the runtime code STATICCALLs precompile 0x01 with GAS (all gas); the dossier lists no replays.
- Ruled out: A signature another party relied on that the contract checks later (PQ-15): the claim signature is checked in the same call that mints to msg.sender.
- Ruled out: A direct mint without a signature: the dispatcher holds only the ERC-20 functions, claim and claimed; claim requires the signer's signature and there is no other mint.
- Ruled out: A closed path: claim has no pause, cap or window; any address with claimed false can call it; the signer is a code-free account at the block (nonce 0, presumed live).
- Ruled out: The amended EIP-8151 covering it: the claimant sends claim and the signer's code cannot have run to vouch; the signer loses nothing (unfixed: third-party).
- Ruled out: Activity: the dossier's scan and use are empty; the card states none.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
