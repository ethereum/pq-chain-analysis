---
id: mmvault-037b39ed-signed-shortcut-lost
format: 2
title: mZRX vault shareholders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x037b39edae767ea692884d51fc697c54e777710e'
  name: MMVault
  code: verified
  code_url: https://etherscan.io/address/0x037b39edae767ea692884d51fc697c54e777710e#code
  copies: 3
  family: 4011af53e03a76701784601de3f5fe4f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell mZRX holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x037b39edae767ea692884d51fc697c54e777710e'
  fn: symbol()(string)
  is: mZRX
  says: the vault's share token is mZRX
  for:
  - what
- id: token
  call: '0x037b39edae767ea692884d51fc697c54e777710e'
  fn: token()(address)
  is: '0xE41d2489571d322189246DaFA5ebDe1F4699F498'
  says: the vault's underlying token is ZRX
  for:
  - what
- id: supply
  call: '0x037b39edae767ea692884d51fc697c54e777710e'
  fn: totalSupply()(uint256)
  is: 5916398858455458023691
  says: 5,916.4 mZRX shares are outstanding at this address
  for:
  - what
  - whose
- id: mint
  source: '0x037b39edae767ea692884d51fc697c54e777710e'
  file: MMVault.sol
  line: 1324
  has: _mint(msg.sender, shares);
  says: deposit mints the shares to the depositor, so the shares are users' holdings
  for:
  - what
  - whose
- id: permit-fn
  selector: '0x037b39edae767ea692884d51fc697c54e777710e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x037b39edae767ea692884d51fc697c54e777710e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x037b39edae767ea692884d51fc697c54e777710e'
  file: MMVault.sol
  line: 873
  has: function permit(address owner, address spender, uint256 amount, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) public virtual override {
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x037b39edae767ea692884d51fc697c54e777710e'
  file: MMVault.sol
  line: 874
  has: 'require(deadline >= block.timestamp, "ERC20Permit: expired deadline");'
  says: the only guard on permit before the signature check is its deadline
  for:
  - notes
- id: recover
  source: '0x037b39edae767ea692884d51fc697c54e777710e'
  file: MMVault.sol
  line: 895
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x037b39edae767ea692884d51fc697c54e777710e'
  file: MMVault.sol
  line: 897
  has: signer != address(0) && signer == owner
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x037b39edae767ea692884d51fc697c54e777710e'
  file: MMVault.sol
  lines:
  - 547
  - 548
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x037b39edae767ea692884d51fc697c54e777710e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x037b39edae767ea692884d51fc697c54e777710e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: deposit-permit
  source: '0x037b39edae767ea692884d51fc697c54e777710e'
  file: MMVault.sol
  line: 1308
  has: IERC2612(address(token)).permit(msg.sender, address(this), _approveAmount, _deadline, v, r, s);
  says: the signed deposit forwards the signature to the underlying token's permit
  for:
  - notes
- id: zrx-no-permit
  selector: '0xe41d2489571d322189246dafa5ebde1f4699f498'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: ZRX has no permit function, so the signed deposit cannot succeed
  for:
  - notes
- id: backing
  call: '0x037b39edae767ea692884d51fc697c54e777710e'
  fn: balance()(uint256)
  is: 6731389428035051701645
  says: the vault reports 6,731.4 ZRX behind its shares, held through its controller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-037b39ed, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit accepts only an ecrecover match with the holder, with no ERC-1271 or code-size check,
    and a direct approve stays open; 5,916 mZRX shares are outstanding. INFORMATIONAL PQ-19 notice.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only an ecrecover signer equal to the holder (MMVault.sol:895-897), no 1271 selector in code, and approve (MMVault.sol:547-548) stays as the direct call"
  claims: "9db84c978f366f9a9cd9ca85559152573ce6c0498927553fe23195b1116e6fcb"
related: []
---

## What happens

This vault issues mZRX shares to ZRX depositors, and a holder can approve a spender of its shares with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x037b39edae767ea692884d51fc697c54e777710e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x037b39edae767ea692884d51fc697c54e777710e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

MMVault is a yVault-style vault over ZRX whose shares (mZRX) are an ERC-20 with permit. deposit mints shares to the depositor (line 1324). permit (line 873) checks only the deadline (line 874), builds the EIP-712 digest with the holder's nonce, recovers the signer with the built-in ecrecover (line 895) and requires a non-zero signer equal to the holder (line 897) before setting the allowance. approve (lines 547-548) sets the caller's own allowance with no signature and no guard. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. State at block 26,438,999: 5,916.4 mZRX outstanding; the vault holds no ZRX itself and balance() reports 6,731.4 ZRX through its controller.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit (lines 873-902) has no such branch.
- Ruled out: another signed function here: ecrecover appears only in permit (line 895). deposit with a signature (lines 1306-1309) forwards it to the underlying token's permit, and ZRX at 0xe41d2489571d322189246dafa5ebde1f4699f498 has no permit selector, so that path recovers nothing and reverts for everyone today; it is not this card.
- Ruled out: a closed path: the only guard on permit is its deadline (line 874); there is no pause, and totalSupply() is 5,916,398,858,455,458,023,691 base units, so holders exist at this address.
- Ruled out: an unused implementation: the address is not a proxy target in the facts, its constructor set token, governance and controller, and it has its own supply.
- Ruled out: a fixed gas amount: permit uses Solidity's built-in ecrecover with no gas argument (line 895); the dossier lists no replay of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
