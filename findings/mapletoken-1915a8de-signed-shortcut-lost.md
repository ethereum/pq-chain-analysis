---
id: mapletoken-1915a8de-signed-shortcut-lost
format: 2
title: Maple Token holders whose accounts take real code lose permit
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
  address: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  name: MapleToken
  code: verified
  code_url: https://etherscan.io/address/0x2feb650302d54c227bb56361005ca3ec7265a40d#code
  proxy_of: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  copies: 2
  family: 39eacd082e7fde032c0b22451fce80ae
  upgradeable: 'yes'
  admin: '0x2efff88747eb5a3ff00d4d8d0f0800e306c0426b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002feb650302d54c227bb56361005ca3ec7265a40d'
  says: the implementation slot names the verified MapleToken implementation
  for:
  - what
- id: permit-fn
  selector: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 64
  has: function permit(address owner_, address spender_, uint256 amount_
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 87
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 89
  has: require(recoveredAddress_ == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  file: modules/erc20/contracts/ERC20Proxied.sol
  lines:
  - 49
  - 52
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2feb650302d54c227bb56361005ca3ec7265a40d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  fn: totalSupply()(uint256)
  is: 11000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  fn: symbol()(string)
  is: MPL
  says: the token's symbol is MPL
  for:
  - what
- id: name
  call: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  fn: name()(string)
  is: Maple Token
  says: the token's name is Maple Token
  for:
  - what
- id: upgrade-set
  source: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  file: contracts/MapleTokenProxy.sol
  lines:
  - 29
  - 43
  has: function setImplementation(address newImplementation_) override external
  says: the proxy has a setImplementation function
  for:
  - upgradeable
- id: upgrade-gate
  source: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  file: contracts/MapleTokenProxy.sol
  line: 32
  has: require(msg.sender == globals_.governor(), "MTP:SI:NOT_GOVERNOR");
  says: setImplementation requires the caller to be the governor
  for:
  - admin
  - upgradeable
- id: upgrade-sched
  source: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  file: contracts/MapleTokenProxy.sol
  line: 36
  has: require(isScheduledCall_, "MTP:SI:NOT_SCHEDULED");
  says: setImplementation requires a scheduled call in Globals
  for:
  - upgradeable
- id: upgrade-write
  source: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  file: contracts/MapleTokenProxy.sol
  line: 40
  has: _setAddress(IMPLEMENTATION_SLOT, newImplementation_);
  says: setImplementation writes the new implementation to the slot
  for:
  - upgradeable
- id: governor
  call: '0x1915a8de08a92b846df7c845e140e4b0714820bd'
  fn: governor()(address)
  is: '0x2eFFf88747EB5a3FF00d4d8d0f0800E306C0426b'
  says: the proxy's governor is 0x2eFFf88747EB5a3FF00d4d8d0f0800E306C0426b
  for:
  - admin
  - upgradeable
- id: governor-code
  code: '0x2efff88747eb5a3ff00d4d8d0f0800e306c0426b'
  is: contract
  says: the governor has contract code, not an empty account
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1915a8de, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: live MapleToken proxy (name Maple Token, symbol MPL,
    non-zero supply) with upgradeable implementation 0x2feb6503 gated to governor 0x2efff887; permit recovers ECDSA
    and compares to owner with no ERC-1271 path; direct approve sets the same allowance; holder whose account takes
    real code loses permit; EIP-7702 delegation still works. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: the MapleToken proxy is initialized and live, its implementation's permit recovers ECDSA and compares to the holder with no ERC-1271 path, direct approve works, and the upgradeable/admin header facts hold; PQ-19 INFORMATIONAL notice is right."
  claims: "00708a93f5c5ec97910611e2a9c62f94ca450391eba0cefc323d704feef8099a"
related: []
---

## What happens

The Maple Token at this address lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2feb650302d54c227bb56361005ca3ec7265a40d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2feb650302d54c227bb56361005ca3ec7265a40d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy at this address delegatecalls to the verified MapleToken implementation at 0x2feb650302d54c227bb56361005ca3ec7265a40d, which inherits ERC20Proxied. permit (modules/erc20/contracts/ERC20Proxied.sol, line 64) builds the EIP-712 digest and recovers the signer with ecrecover on line 87; line 89 requires the recovered address to equal owner_ and be nonzero. approve (line 49) calls _approve(msg.sender, spender_, amount_) with no signature. Nothing in the code asks the holder's account: neither ERC-1271 selector is present in the implementation bytecode. Under EIP-8151 ecrecover returns no address once the holder's account has real code, so permit reverts; an EIP-7702 delegation still recovers. The proxy's implementation slot can be changed by setImplementation, gated to the governor (0x2eFFf88747EB5a3FF00d4d8d0f0800E306C0426b) and a scheduled call in Globals.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector is in the implementation bytecode, and permit has no such branch in the source.
- Ruled out: another signed function left out of the card: the only ecrecover in the verified source of the implementation is in permit; addModule, removeModule, burn and mint need the governor or a module, and the remaining functions are plain ERC-20.
- Ruled out: an unused or retired address: name() is 'Maple Token', symbol() is 'MPL' and totalSupply() is non-zero at this proxy; the implementation slot names the verified implementation 0x2feb650302d54c227bb56361005ca3ec7265a40d.
- Ruled out: a fixed-gas break under EIP-8151 alone: the source passes no gas cap to ecrecover, and the dossier lists no replay for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
