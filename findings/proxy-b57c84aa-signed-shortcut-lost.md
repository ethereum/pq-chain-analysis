---
id: proxy-b57c84aa-signed-shortcut-lost
format: 2
title: Wallet access keys with real code lose relayed signed calls
status: candidate
severity: INFORMATIONAL
justification: Only the relayed signed calls stop for an access key whose account takes real code; direct calls
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xb57c84aaba0319e5fe481efc9518be541bf8bf29#code
  copies: 545102
  family: 0fdf2040a8a1cc81bd45a068c7cb0828
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send calls directly with confirmAndForward, or grant access to another key, before an access key's account
  takes real code.
evidence_level: bytecode
checks:
- id: delegate
  bytecode: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  has: 73c3b2ae46792547a96b9f84405e36d0e07edcd05c
  says: the address is a small proxy whose code names 0xc3b2ae46 as the constant code it delegate-calls
  for:
  - notes
- id: ecrec-forward
  bytecode: '0xc3b2ae46792547a96b9f84405e36d0e07edcd05c'
  has: 60019260808083019392601f198301929081900390910190868661646e5a03f1
  says: the routine behind forwardOnBehalf calls the recovery precompile at address 1 with all gas but 25,710
  for:
  - evidence-1
  - justification
  - what
- id: ecrec-act
  bytecode: '0xc3b2ae46792547a96b9f84405e36d0e07edcd05c'
  has: 600192608080840193601f198301929081900390910190868661646e5a03f1
  says: the routine behind actOnBehalf calls the recovery precompile at address 1 with all gas but 25,710
  for:
  - evidence-1
  - justification
  - what
- id: access-after-recover
  bytecode: '0xc3b2ae46792547a96b9f84405e36d0e07edcd05c'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff811660009081526020819052604090205460ff16
  says: after recovery the recovered address is looked up in the mapping at slot 0, the access list
  for:
  - evidence-1
  - justification
  - what
- id: caller-guard
  bytecode: '0xc3b2ae46792547a96b9f84405e36d0e07edcd05c'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff331660009081526020819052604081205460ff168061
  says: direct functions look the caller up in the same access mapping at slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-caf
  selector: '0xc3b2ae46792547a96b9f84405e36d0e07edcd05c'
  fn: confirmAndForward(address,uint256,bytes,bytes32,uint256,uint8,bytes32,bytes32)
  says: the code has a direct confirmAndForward function
  for:
  - action
  - justification
- id: sel-grant
  selector: '0xc3b2ae46792547a96b9f84405e36d0e07edcd05c'
  fn: grantAccess(address)
  says: the code has a grantAccess function to add a key to the access list
  for:
  - action
- id: granted
  call: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  fn: granted(address)(bool)
  args:
  - '0xc24469c9ae6b04da44c2eb8e301d044077b03672'
  is: true
  says: the wallet reports this key as granted
  for:
  - evidence-2
- id: slot-access
  storage: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  slot: '0xed0f7597f763f5fdaa90c924de966aa4cc7b4b7b1f277bdb812b745a3c543d53'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the access mapping at slot 0 is set for key 0xc24469c9ae6b04da44c2eb8e301d044077b03672
  for:
  - evidence-1
  - evidence-2
- id: key-nonce
  nonce: '0xc24469c9ae6b04da44c2eb8e301d044077b03672'
  is: 0
  says: the access key has never sent a transaction
  for:
  - evidence-2
- id: key-code
  code: '0xc24469c9ae6b04da44c2eb8e301d044077b03672'
  is: empty
  says: the access key's account has no code
  for:
  - evidence-2
- id: secure
  call: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  fn: alwaysRequireCosignature()(bool)
  is: true
  says: 'secure mode is on: calls need the cosigner''s approval'
  for:
  - what
- id: cosigner
  call: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  fn: cosigner()(address)
  is: '0xe6a4f92579facb4026096f017243ee839ff72fd1'
  says: the cosigner contract this wallet asks
  for:
  - what
- id: oracle
  call: '0xe6a4f92579facb4026096f017243ee839ff72fd1'
  fn: isOracle(address)(bool)
  args:
  - '0x809f68410036cec2315e16591e100f23482ed471'
  is: true
  says: the cosigner contract still lists the oracle that confirmed the 2017 call
  for:
  - notes
- id: proxy
  call: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  fn: proxy()(address)
  is: '0xc1c9ccf9aa30d0f99680f3a0b9d64e7db0808352'
  says: the proxy that forward calls
  for:
  - what
- id: proxy-owner
  call: '0xc1c9ccf9aa30d0f99680f3a0b9d64e7db0808352'
  fn: contractOwner()(address)
  is: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  says: this wallet owns the proxy
  for:
  - what
- id: proxy-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1c9ccf9aa30d0f99680f3a0b9d64e7db0808352'
  is: 9646800851212990700
  says: the proxy holds 9.6468 ETH
  for:
  - what
- id: tx-2017
  tx: '0x609a5fc91c20d9426efaea8b0ca70d6b6814ffb73ceff730b4fb607688fadd1c'
  to: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  says: a relayer's confirmAndForwardOnBehalf call to this wallet, at block 4,304,160
  for:
  - evidence-3
- id: cosigner-log
  logs: '0xe6a4f92579facb4026096f017243ee839ff72fd1'
  topic: '0xbece3b94153cfdfde83f63717f4c52898bbccf2b65d21fb90aced281cf9bb79b'
  from: 4304160
  to: 4304160
  has: b57c84aaba0319e5fe481efc9518be541bf8bf29
  says: in that block the cosigner contract logged a confirmation that names this wallet
  for:
  - evidence-3
- id: name-src
  source: '0xb57c84aaba0319e5fe481efc9518be541bf8bf29'
  file: Proxy.sol
  line: 4
  has: contract Proxy {
  says: the verified source names the contract Proxy
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b57c84aa, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-17 to PQ-19 INFORMATIONAL candidate: relayed calls lost to an access key with real code, confirmAndForward
    stays; name Proxy added with a source check at filing, no claim changed; refuter agreed'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wallet access keys with real code lose relayed signed calls: all 20 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this issue"
  claims: "9647701de34ba068343371422ac5d8ec6ef19cae477237edd68675fdcd605340"
related: []
---

## What happens

This wallet owns a proxy that holds 9.65 ETH. With a cosigner's approval, a key on its access list moves funds by a direct call or by signing a call a relayer sends. If that key's account takes real code, its signed calls are refused; direct calls stay open and an EIP-7702 delegation keeps signing.

## Evidence

- [The code](https://etherscan.io/address/0xc3b2ae46792547a96b9f84405e36d0e07edcd05c#code) recovers a relayed call's signer and requires it on the access list; a direct call checks the caller on the same list.
- The access list holds [an account](https://etherscan.io/address/0xc24469c9ae6b04da44c2eb8e301d044077b03672) that has no code and has never sent a transaction itself.
- [A relayer's signed call](https://etherscan.io/tx/0x609a5fc91c20d9426efaea8b0ca70d6b6814ffb73ceff730b4fb607688fadd1c) to this wallet was confirmed by its cosigner contract in September 2017.

## Reviewer notes

### Mechanism

The address is a 131-byte proxy that delegate-calls a constant implementation, 0xc3b2ae46. Two internal routines recover a signer (CALL to 0x01 with all gas but 25,710, at 0x12c9 and 0x1e87): the one reached by forwardOnBehalf and confirmAndForwardOnBehalf checks a nonce above lastNonce (slot 3), requires the recovered address in the access mapping (slot 0), stores the nonce and calls this.forward; the one reached by actOnBehalf does the same and then calls the wallet itself with the signed data. forward, confirmAndForward, grantAccess and revokeAccess admit the caller when it is in the same mapping, or the wallet itself (0x1b47, 0x08e6). With secure mode on (alwaysRequireCosignature true), forward asks the cosigner contract consumeOperation for the call's hash; confirmAndForward and confirmAndForwardOnBehalf first pass a cosigner signature to its confirm. forward calls the proxy at slot 2, which this wallet owns. An access key whose account takes real code no longer recovers, so its relayed calls fail the access check; the same key calling confirmAndForward or forward directly passes the caller check.

### Checks

- Header facts: this address alone, at block 26,438,999; 545,102 addresses run this code.
- Ruled out: a gas amount fixed in the code: both recoveries forward all gas but 25,710, so EIP-8151's higher price breaks nothing by itself; no replay of this code is in the dossier.
- Ruled out: an ERC-1271 path for an access key with code: the signed routines read only the recovered address; the direct path instead checks the caller.
- Ruled out: a closed path: the access key is set and has no code, secure mode is on and the cosigner contract still lists oracle 0x809f68410036cec2315e16591e100f23482ed471 (isOracle true); whether the cosigner service still signs is a question.
- Ruled out: the cosigner contract 0xe6a4f92579facb4026096f017243ee839ff72fd1 recovers its own oracles' signatures; that is another address and not this card.
- Ruled out: the row's earlier reading (a stored signer to rotate via setCosignerAddress): that setter replaces the cosigner contract, which is called, never recovered; the recovered key is checked against the access list and keeps a direct call.
- Ruled out: 545,101 other addresses run this code with their own access lists, proxies and holdings; this card covers this address only.

### Questions

- Who holds access key 0xc24469c9ae6b04da44c2eb8e301d044077b03672, and which other keys the access list holds (GrantAccess and RevokeAccess logs of this address): this decides whose money the proxy's 9.65 ETH is, and who the action is for.
- Does the cosigner service behind 0xe6a4f92579facb4026096f017243ee839ff72fd1 still confirm operations for this wallet? Without it neither the signed nor the direct path moves funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
