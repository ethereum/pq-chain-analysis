---
id: contract-4accf543-signer-upgrade-only
format: 2
title: 'Locked TUNE can''t be claimed back if the claim signer takes real code'
status: confirmed
severity: HIGH
justification: 'If the signer takes real code, users can''t get back TUNE they locked or make it vouch; only the owner''s upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  code: bytecode
  code_url: https://etherscan.io/address/0x4accf5437b02acacfa738f1eca8db7c684f8082d#code
  proxy_of: '0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b'
  copies: 2
  family: 47bf5bed84ba188904ecba342e6337fb
  upgradeable: 'yes'
  admin: '0xcc9f6171966df81097db10b79abe6d140cdbdd8b'
value:
  usd: 731
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Before the signer''s account takes real code, upgrade the proxy to code whose signer can be replaced.'
evidence_level: bytecode
checks:
- id: signer
  call: '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  fn: signerAddress()(address)
  is: '0xda55fc28eacd5164fda26750d3da00928da9bf93'
  says: the stored claim signer
  for:
  - what
- id: signerthen
  call: '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  fn: signerAddress()(address)
  is: '0xda55fc28eacd5164fda26750d3da00928da9bf93'
  at: 21380330
  says: the same signer was set just before the cited claim
  for:
  - evidence-2
- id: slot2
  storage: '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  slot: '0x2'
  is: '0x00000000000000000000da55fc28eacd5164fda26750d3da00928da9bf930001'
  says: slot 2 holds the signer above the initialized flag, which is set
  for:
  - evidence-3
  - what
- id: read
  bytecode: '0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b'
  has: 028054906101000a90046001600160a01b031661
  says: the claim reads the signer from slot 2 before checking the signature
  for:
  - evidence-1
  - justification
  - what
- id: inv
  bytecode: '0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b'
  has: 24b73b30b634b21039b4b3b760a11b60
  says: a signature that does not match the signer reverts with Invalid sign
  for:
  - evidence-1
  - evidence-2
  - what
- id: rec
  bytecode: '0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b'
  has: 019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: init
  bytecode: '0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b'
  has: 546001600160a01b03808616620100000262010000600160b01b03199092169190911790915560
  says: the initializer writes the signer into slot 2
  for:
  - evidence-3
  - justification
  - what
- id: nosetter1
  selector: '0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b'
  fn: setSignerAddress(address)
  absent: true
  says: the code has no setSignerAddress function
  for:
  - notes
- id: no1271
  bytecode: '0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271
  for:
  - notes
- id: signercode
  code: '0xda55fc28eacd5164fda26750d3da00928da9bf93'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: admin
  call: '0xcc9f6171966df81097db10b79abe6d140cdbdd8b'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  is: '0xcc9f6171966df81097db10b79abe6d140cdbdd8b'
  says: this ProxyAdmin is the proxy's admin
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xcc9f6171966df81097db10b79abe6d140cdbdd8b'
  fn: owner()(address)
  is: '0x87ff4837306d7f67c182876ede3215dc8b90a6aa'
  says: the account that can upgrade the proxy
  for:
  - action
  - evidence-3
  - justification
- id: ownernonce
  nonce: '0x87ff4837306d7f67c182876ede3215dc8b90a6aa'
  min: 19
  says: the owner has sent transactions
  for:
  - evidence-3
- id: upgsel
  selector: '0xcc9f6171966df81097db10b79abe6d140cdbdd8b'
  fn: upgrade(address,address)
  says: the ProxyAdmin has an upgrade function
  for:
  - action
  - evidence-3
- id: claimtx
  tx: '0xc05eb833a058b8b938e1a6a8d1556a2a29e00604529dc4dba5de0c6ae49149d3'
  to: '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  ok: true
  says: a claim to this proxy succeeded
  for:
  - evidence-2
- id: paused
  call: '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4accf5437b02acacfa738f1eca8db7c684f8082d'
  is: '405105683748726979'
  says: the proxy holds 0.405 ETH
  for:
  - notes
- id: paylog
  logs: '0x2837d5a6503c6c0b17cceed42e01026461b5bfef'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000004accf5437b02acacfa738f1eca8db7c684f8082d'
  - '0x000000000000000000000000ed8ea9d89572008d21df6b2516afca3745237edf'
  from: 21380331
  to: 21380331
  count: 1
  has: 1e70b3ff53dbc25800000
  says: in the cited claim's block the proxy transferred 2,300,000 TUNE to the claimer
  for:
  - what
- id: "who-sends"
  tx: "0x924615760cc083af1a37a5943c55839ed97786ed67382134c85d9f09460d5ee5"
  to: "0x4accf5437b02acacfa738f1eca8db7c684f8082d"
  ok: true
  says: "an account other than the key sent this signed claim, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "user-locks"
  tx: "0xcd5b4b1cf8359864e8e2581f62db21e67aae940cb7f2c5c3fdf03d42ae19c93a"
  to: "0x4accf5437b02acacfa738f1eca8db7c684f8082d"
  ok: true
  says: "a user locked TUNE here with a call that needs no signature"
  for:
  - what
  - justification
  - notes
- id: "sweep-admin"
  call: "0x4accf5437b02acacfa738f1eca8db7c684f8082d"
  data: "0x8f4ee0710000000000000000000000002837d5a6503c6c0b17cceed42e01026461b5bfef0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x87ff4837306d7f67c182876ede3215dc8b90a6aa"
  is: "0x"
  says: "the admin can take TUNE out with safuToken"
  for:
  - notes
  - what
- id: "sweep-self"
  call: "0x4accf5437b02acacfa738f1eca8db7c684f8082d"
  data: "0x8f4ee0710000000000000000000000002837d5a6503c6c0b17cceed42e01026461b5bfef0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x87ff4837306d7f67c182876ede3215dc8b90a6aa"
  override: {"0x2837d5a6503c6c0b17cceed42e01026461b5bfef": {"code": "0x365f5f37365ffd"}}
  reverts_with: "0xa9059cbb00000000000000000000000087ff4837306d7f67c182876ede3215dc8b90a6aa0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  says: "safuToken pays its caller: with TUNE's code replaced by one that returns its input, the call it makes is transfer(admin, amount)"
  for:
  - notes
  - what
- id: "sweep-others"
  call: "0x4accf5437b02acacfa738f1eca8db7c684f8082d"
  data: "0x8f4ee0710000000000000000000000002837d5a6503c6c0b17cceed42e01026461b5bfef0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "must have admin role"
  says: "nobody else can call it"
  for:
  - notes
- id: "tune-held"
  call: "0x2837d5a6503c6c0b17cceed42e01026461b5bfef"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4accf5437b02acacfa738f1eca8db7c684f8082d"]
  is: "101410000000000000000000000"
  says: "the proxy holds 101.41 million TUNE"
  for:
  - whose
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4accf543, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the root issue signer-upgrade-only: a token claim contract behind an upgradeable proxy
    (unverified implementation, read from the bytecode) pays a claim only on an ECDSA signature from one signer
    that only its initializer sets; no setter, no ERC-1271 path. If that signer takes real code, claims revert until
    the proxy''s admin (an account with no code, 19 transactions, also the default admin) upgrades it: a migration
    notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. Not paused; it holds 0.405 ETH
    and 101.41M TUNE, and nobody called it in 90 days. The refuter agreed and read the cited claim''s Transfer log
    (2,300,000 TUNE paid to the claimer), which the reader added as the check behind ''pays out claims''. A candidate:
    unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim recovers via precompile 1 and reverts \"Invalid sign\" unless it matches slot-2 signer; bytecode writes slot 2 only in the initializer (other SSTOREs: slots 3, 4, 7, maps); ProxyAdmin can upgrade"
  claims: "686c0ff39f78f4d37ff21cbcb2121f81deee15029934e66d2d2b75d1b5f2bdff"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the claim recovers the stored signer (code-less), the signer is written only in the initializer, and safuToken pays the admin itself; the ProxyAdmin owner can upgrade."
  claims: "51eb5283d4bd9329c972127952b2712fa46f5ccd99abeedcc0c15b2e2fc3ced7"
related: []
---

## What happens

Users lock TUNE here and get it back, with rewards, only by a claim signed with ECDSA by one stored signer. If that signer's account takes real code, claims fail until the owner upgrades the proxy, and users can't make it vouch. The admin can take the tokens out, but only to itself.

## Evidence

- The [contract code](https://etherscan.io/address/0x4ca1e3b9ef407a634934251aa9f05c9894dd7e6b#code) recovers the claim signature and reverts with "Invalid sign" unless it matches the stored signer.
- A [claim](https://etherscan.io/tx/0xc05eb833a058b8b938e1a6a8d1556a2a29e00604529dc4dba5de0c6ae49149d3) succeeded with the signer's signature.
- The signer is written only at initialization; the [proxy admin](https://etherscan.io/address/0xcc9f6171966df81097db10b79abe6d140cdbdd8b), owned by an account in use, can upgrade the proxy.

## Reviewer notes

### Mechanism

Unverified implementation 0x4ca1…7e6b behind an EIP-1967 transparent proxy. The claim function (selector 0xa4b5f564) reads the signer from slot 2 shifted by 16 bits (offset 0x996), calls the helper at 0x0da8 (also exposed as isValidSign(bytes,bytes32,address), 0xb90e450b), which hashes the claim, calls the ecrecover precompile with all remaining gas (offset 0x16e8 to 0x16fe) and compares the result; a mismatch reverts with "Invalid sign" (0x9cd). The claim then checks claim id and hash not used, the deadline, the contract's token and ETH balances and the pause flag (slot 7), and pays out. signerAddress() returns the same slot-2 value. The only SSTOREs to slot 2 are in the initializer (0x6a3 to 0x72b, guarded by "Initializable: contract is already initialized"); the other setters write slot 3 (setDepositAddress), slot 4 (setCommitToken) and slot 7 (setPause). Slot 2 holds the signer with the initialized flag set. AccessControl roles (grantRole, revokeRole) gate the admin setters and withdrawals only; they do not change the signer. The ProxyAdmin 0xcc9f…dd8b (upgrade, upgradeAndCall) is owned by 0x87ff…a6aa, an account without code at nonce 19, which also holds DEFAULT_ADMIN_ROLE. Who loses: users with TUNE locked. 0xed8ea9d8 locked 2 million TUNE at block 21,379,799 and claimed 2.3 million at 21,380,331; 0xf1690208 locked 100,000 and has not claimed. safuToken, the admin's exit, pays its caller, so it returns nothing to a user. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH: others' funds would lock for good, and an upgrade by the proxy admin's live owner prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: a function that replaces the signer: no SSTORE to slot 2 outside the initializer, and setSignerAddress/setSigner selectors are absent; so the old root issue (rotate the key) does not apply, the key changes only by an upgrade.
- Ruled out: a fixed gas amount to the precompile: the call forwards GAS; no rated gas finding.
- Ruled out: the signer is unset or already has code: signerAddress() is 0xda55…bf93, an account without code at nonce 0, the address recovered in the 22 known claims (blocks 21,380,331 to 21,398,894).
- Ruled out: a dormant or closed path: the contract is not paused and holds 0.405 ETH and 101.41 million TUNE, so claims can still run; no call in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
