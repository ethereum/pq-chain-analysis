---
id: whitelistsendassetsgate-2fa5efce-signed-shortcut-lost
format: 2
title: Signed whitelisting in this deposit gate needs a whitelister without real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nobody can whitelist here now: the whitelister is a gate copy that cannot sign or call; the Safe
  can name a new one.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  name: WhitelistSendAssetsGate
  project: morpho
  code: verified
  code_url: https://etherscan.io/address/0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522#code
  copies: 5
  family: 71ae335769b531336eec4cf187b57587
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a working whitelister with setWhitelister; if it is an EOA, replace its key before that account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 89
  has: address recovered = ecrecover(digest, v, r, s);
  says: setIsWhitelistedWithSig recovers the signer with ecrecover
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: compare
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 90
  has: recovered == whitelister, InvalidSigner());
  says: the recovered address must be the stored whitelister
  for:
  - evidence-1
  - what
- id: direct
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  lines:
  - 63
  - 66
  has: isWhitelisted[account] = newIsWhitelisted;
  says: setIsWhitelisted sets the same flag by a direct call
  for:
  - what
- id: directguard
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 64
  has: require(msg.sender == whitelister, NotWhitelister());
  says: the direct call is open to the whitelister, whatever its code
  for:
  - notes
- id: setter
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  lines:
  - 57
  - 59
  has: require(msg.sender == roleSetter, NotRoleSetter());
  says: setWhitelister lets the roleSetter replace the whitelister
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cansend
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 48
  has: return isWhitelisted[
  says: canSendAssets answers from the whitelist
  for:
  - what
- id: purpose
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 12
  has: restrict who the funds are initially owned by in a vault's deposits/mints
  says: the gate restricts who may fund a vault's deposits
  for:
  - what
- id: wl
  call: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  fn: whitelister()(address)
  is: '0x58A24bD8Ca5904f2e545580006428cFd6a5B88a0'
  says: the stored whitelister at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wlcode
  code: '0x58a24bd8ca5904f2e545580006428cfd6a5b88a0'
  is: contract
  says: the whitelister holds real code, not an EIP-7702 delegation
  for:
  - what
- id: rs
  call: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  fn: roleSetter()(address)
  is: '0x827e86072B06674a077f592A531dcE4590aDeCdB'
  says: the stored role setter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safever
  call: '0x827e86072b06674a077f592a531dce4590adecdb'
  fn: VERSION()(string)
  is: 1.4.1
  says: the role setter is a Safe 1.4.1
  for:
  - action
  - evidence-3
  - what
- id: thr
  call: '0x827e86072b06674a077f592a531dce4590adecdb'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 owner signatures
  for:
  - action
  - evidence-3
  - what
- id: owners
  call: '0x827e86072b06674a077f592a531dce4590adecdb'
  fn: getOwners()(address[])
  is:
  - '0x1710932cf538F38E7bcFC30AAae389B24dD004f6'
  - '0x44e6E4152a60D594c175BFeD42E68ad62FFB5871'
  - '0xfB3e98B5d59505Ceb259E9874b4553fD27FCCe3c'
  - '0x7307Bf07641a794fdBc2391d0983a7f1cFa36E4B'
  - '0x1936552B58Be97fFD9c7c1DD28E675b7B022F16d'
  - '0xd824031D4A115590e6Ff26e4e23fC346ab4cB2Db'
  - '0x4c23E86A9D8506a43046C15Be1b7fA0B6F3427DE'
  - '0x5868aaa8d66023137365ADAe9634A9D8834d488d'
  - '0x1Dc4354B39554251d4a2C4b571906e7EbAe535A3'
  says: the Safe has 9 owners
  for:
  - what
- id: safenonce
  call: '0x827e86072b06674a077f592a531dce4590adecdb'
  fn: nonce()(uint256)
  is: '343'
  says: the Safe has executed 343 transactions, so it is in use
  for:
  - action
- id: team
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 2
  has: Copyright (c) 2026 Morpho Association
  says: the verified source names Morpho as its author
  for:
  - project
- id: wlsize
  code: '0x58a24bd8ca5904f2e545580006428cfd6a5b88a0'
  is: contract
  bytes: 2169
  says: the whitelister runs 2,169 bytes of code, the size of this gate's code
  for:
  - action
  - evidence-2
  - justification
- id: wlprefix
  bytecode: '0x58a24bd8ca5904f2e545580006428cfd6a5b88a0'
  has: '0x6080806040526004361015610012575f80fd5b5f3560e01c90816309ec923a14610724575080631e45fc781461068757806320fe8d58146105b657806322758a4a1461058e5780633644e5151461056c5780633af32abf1461052f5780633f6481ad14610508578063692bf818146104cb5780637af7da2f146102f25780637ecebe00146102ba578063ac9650d81461019b578063c2adf6071461012d5763f98f5b92146100ab575f80fd5b34610129576020366003190112610129576100c46107b0565b5f546001600160a01b0316330361011a57600180546001600160a01b0319166001600160a01b039290921691821790557f0ca44eaf19ec8e07aaa42c7f82892b8ff7de9faf7b420a750585730a0b0b38785f80a2005b631ed3e76760e01b5f5260045ffd5b5f80'
  says: the whitelister's code starts with the same 300 bytes as this gate's code
  for:
  - evidence-2
  - justification
- id: ownprefix
  bytecode: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  has: '0x6080806040526004361015610012575f80fd5b5f3560e01c90816309ec923a14610724575080631e45fc781461068757806320fe8d58146105b657806322758a4a1461058e5780633644e5151461056c5780633af32abf1461052f5780633f6481ad14610508578063692bf818146104cb5780637af7da2f146102f25780637ecebe00146102ba578063ac9650d81461019b578063c2adf6071461012d5763f98f5b92146100ab575f80fd5b34610129576020366003190112610129576100c46107b0565b5f546001600160a01b0316330361011a57600180546001600160a01b0319166001600160a01b039290921691821790557f0ca44eaf19ec8e07aaa42c7f82892b8ff7de9faf7b420a750585730a0b0b38785f80a2005b631ed3e76760e01b5f5260045ffd5b5f80'
  says: this gate's code starts with the same 300 bytes
  for:
  - evidence-2
  - justification
- id: wlwl
  call: '0x58a24bd8ca5904f2e545580006428cfd6a5b88a0'
  fn: whitelister()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the whitelister contract's own whitelister is unset
  for:
  - action
  - evidence-2
  - justification
- id: calls
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 37
  has: address(this).delegatecall(data[i]);
  says: multicall only delegate-calls the gate itself
  for:
  - action
  - evidence-2
  - justification
- id: callinit
  source: '0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522'
  file: lib/vault-v2/src/periphery/WhitelistSendAssetsGate.sol
  line: 48
  has: IIntermediary(account).initiator()
  says: the gate's only other outside call is a view initiator()
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fa5efce, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2 and justification: the whitelister 0x58a2... is a copy of this gate (same code) and
    cannot call setIsWhitelisted; at the block neither path can whitelist until the Safe names a new whitelister;
    action: there is no current ECDSA whitelister; the action should tell the role-setter Safe to name a working
    whitelister, and to rotate it before it takes code if it is an EOA (the card was edited after this answer)'
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL, corrected by its author on the refuter''s objection.
    This Morpho deposit gate lets a whitelister add accounts by signature or directly with setIsWhitelisted. Its
    current whitelister 0x58a2... runs a copy of this gate''s own code (2,169 bytes, identical code, its own whitelister()
    unset), so it can neither sign nor call setIsWhitelisted: nobody can whitelist on this gate until the 3-of-9
    role-setter Safe names a working whitelister, which, if an EOA, must replace its key before its account takes
    real code. The path is dormant, not closed. Evidence-2, the justification and the action now say so.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setIsWhitelistedWithSig (lines 89-90) beside setIsWhitelisted (63-66); the whitelister runs this gate's exact code (same code hash at the block) and the roleSetter Safe can reopen the path, as stated"
  claims: "7e348acfac868e7e55e46dd0ee99cc62fc1b0c336446666d6e250048b2bf26dd"
related: []
---

## What happens

This gate lists who may send assets into a vault's deposits; its whitelister adds accounts by a direct call or by an ECDSA signature. The whitelister is a contract with real code, so the signed path is dormant; a 3-of-9 Safe can name another whitelister.

## Evidence

- [setIsWhitelistedWithSig](https://etherscan.io/address/0x2fa5efcea3e5bbc752d04f6521e5bdc9c19e1522#code) accepts a signature only if ecrecover returns the stored whitelister.
- [The whitelister](https://etherscan.io/address/0x58a24bd8ca5904f2e545580006428cfd6a5b88a0#code) is a copy of this gate: it cannot sign, and its code never calls setIsWhitelisted.
- [The role setter](https://etherscan.io/address/0x827e86072b06674a077f592a531dce4590adecdb) is a Safe 1.4.1 with threshold 3 that can replace the whitelister.

## Reviewer notes

### Mechanism

setIsWhitelistedWithSig (lines 77-93) checks the deadline, builds an EIP-712 digest with the account's nonce, recovers it with ecrecover (line 89) and requires the result to equal the stored whitelister (line 90), then sets isWhitelisted. setIsWhitelisted (lines 63-67) does the same act for msg.sender == whitelister, so the whitelister keeps the act by a direct call after moving to real code; only the relayed signature is lost. canSendAssets (line 48) reads isWhitelisted. setWhitelister (lines 57-61) lets the roleSetter replace the whitelister. At block 26,438,999 the whitelister is 0x58a24bd8ca5904f2e545580006428cfd6a5b88a0, a contract with real code that is a copy of this gate (2,169 bytes, same code) whose own whitelister is unset; it cannot sign, and its only outside calls are a view initiator(), ecrecover and a self-delegatecall, so it never calls setIsWhitelisted. Nobody can whitelist on this gate, by signature or directly, and the signed path is dormant; the roleSetter is 0x827e86072b06674a077f592a531dce4590adecdb, a Safe 1.4.1 with 9 owners, threshold 3 and nonce 343, which can set an ECDSA whitelister and reopen the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a whitelister with code: setIsWhitelistedWithSig only calls ecrecover (lines 89-90), and the gate holds no isValidSignature call.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; nothing fails under the change with nobody migrating.
- Ruled out: a closed path: the whitelister is a contract today, but the roleSetter Safe can set a new whitelister with setWhitelister (lines 57-61), so the path is dormant, not closed.
- Ruled out: the stored-key notice this row first claimed: the whitelister's act stays open by a direct call to setIsWhitelisted, so only the signed shortcut is lost.
- Ruled out: funds at this address: it holds no ETH at the block; which vault uses this gate needs event logs and is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
