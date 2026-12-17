---
id: decentralizedeuro-37688530-signed-shortcut-lost
format: 2
title: dEURO signed approvals and transfers fail for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Signed paths are lost for holders whose accounts take real code; direct calls remain and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  name: DecentralizedEURO
  code: verified
  code_url: https://etherscan.io/address/0x37688530bef38711d600ee5773c21cc27c49a2aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and signed transfers fail once their account takes real code; approve and transfer
  still work.
evidence_level: source
checks:
- id: permit
  source: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitcheck
  source: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals the holder argument
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  file: contracts/impl/ERC3009.sol
  line: 164
  has: require(ECDSA.recover(hash, v, r, s) == from, _INVALID_SIGNATURE_ERROR);
  says: signed transfers require the ECDSA-recovered signer to equal the payer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA helper calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 129
  has: address owner = _msgSender();
  says: approve sets the allowance of the calling account with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 104
  - 106
  has: _transfer(owner, to, value);
  says: transfer moves the calling account's tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no1271
  bytecode: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply is 0 at the block
  for:
  - what
- id: reservesupply
  call: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: totalSupply()(uint256)
  is: 0
  says: the reserve's share supply is 0 at the block
  for:
  - notes
- id: reservelink
  call: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: dEURO()(address)
  is: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  says: the reserve contract points back at this token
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
- who: r-376885301, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DecentralizedEURO-code token: permit and the ERC-3009 transfers check only ECDSA, approve and transfer
    stay open: PQ-19 INFORMATIONAL notice. Supply 0; not the main dEURO deployment as far as read. Refuter agreed.
    No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:61-64) and ERC3009.sol:164 require ECDSA signer == holder, approve/transfer act for msg.sender; card states supply 0 at the block, so the paths carry no balance"
  claims: "62aeaca1a6382d3c578af6c9e435f896dbc5acd3e0a9fe42da6b12512fc7a3ed"
related: []
---

## What happens

Holders can approve by signed permit or by approve, and transfer by signed authorization or by transfer. The signed paths recover the holder with ECDSA and fail once its account takes real code; an EIP-7702 delegation still recovers. At the block the supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x37688530bef38711d600ee5773c21cc27c49a2aa#code) recovers the signer with ECDSA and reverts unless it equals the holder argument.
- [transferWithAuthorization](https://etherscan.io/address/0x37688530bef38711d600ee5773c21cc27c49a2aa#code) requires the ECDSA-recovered signer to equal the payer.
- [approve and transfer](https://etherscan.io/address/0x37688530bef38711d600ee5773c21cc27c49a2aa#code) act for the calling account with no signature.

## Reviewer notes

### Mechanism

The address is a standalone, non-upgradeable DecentralizedEURO token (ERC20Permit plus an ERC-3009 extension); its constructor deployed its Equity reserve, whose dEURO() points back here. permit (ERC20Permit.sol 44-67) hashes the request with the holder's nonce, recovers the signer with OpenZeppelin ECDSA (which calls the ecrecover precompile) and reverts unless it equals the owner argument. transferWithAuthorization and receiveWithAuthorization (ERC3009.sol 57-122, 144-170) check the time window and the unused nonce, then require the recovered signer to equal from before moving tokens; cancelAuthorization (132-142) requires the authorizer's own ECDSA signature. None of them asks a signer with code through ERC-1271. Under EIP-8151 a holder whose account takes real code loses all four signed paths, while approve and transfer, which act for msg.sender, keep working; an EIP-7702 delegation still recovers. At block 26,438,999 the token's supply and its reserve's supply are both 0, so no holder can use either path with a balance today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: the runtime code has no isValidSignature selector (0x1626ba7e) and the source has no such call.
- Ruled out: Use through proxies or copies: the study's tables list no copies, proxies or delegate runners of this code; the address keeps its own state (supply, reserve).
- Ruled out: A failure without migration: the dossier lists no replays; every recovery compares with an argument holder, with no fixed gas or stored key.
- Ruled out: A rated signature re-check: an authorization not yet executed can be replaced by a direct transfer; nothing another party holds is re-checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
