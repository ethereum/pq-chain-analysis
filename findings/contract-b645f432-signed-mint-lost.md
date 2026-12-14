---
id: contract-b645f432-signed-mint-lost
format: 2
title: Signed mint stops working if its minter takes real code; direct mint stays
status: confirmed
severity: INFORMATIONAL
justification: Only the signed mint is lost; the same minter can still mint by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  name: "TokenERC20"
  code: verified
  code_url: https://etherscan.io/address/0xb645f43266969ff209dd2962fbcb0ad9f54109fe#code
  copies: 450
  family: 983471807104f545e2deed96eb3a24b9
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint with mintTo from the minter account instead of signed requests once it takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 173
  - 176
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: a request is valid when the recovered signer holds the minter role and the id is unused
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 179
  - 181
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature calls verifyRequest first
  for:
  - notes
- id: vreq
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 251
  - 254
  has: require(success, "invalid signature");
  says: verifyRequest requires verify to succeed
  for:
  - notes
- id: minter
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds the minter role
  for:
  - what
  - whose
- id: admin
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xD5Bb2cA25C77cEb5F7d903B431fE2497E754d383'
  says: the default admin is the account that holds the minter role
  for:
  - whose
- id: signer-eoa
  code: '0xd5bb2ca25c77ceb5f7d903b431fe2497e754d383'
  is: empty
  says: that account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xd5bb2ca25c77ceb5f7d903b431fe2497e754d383'
  min: 203
  says: that account has sent transactions
  for:
  - notes
- id: ctype
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: contractType()(bytes32)
  is: '0x546f6b656e455243323000000000000000000000000000000000000000000000'
  says: the contract reports type TokenERC20
  for:
  - notes
- id: clone
  bytecode: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  has: 73e9417fbe4e1d1e70aae00b76e9b54599707c49e05af4
  says: the runtime code delegates to a constant implementation address; its 44 bytes hold no setter
  for:
  - notes
- id: mintto
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 167
  - 168
  has: function mintTo(
  says: mintTo is a direct mint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintto-ok
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  from: '0xD5Bb2cA25C77cEb5F7d903B431fE2497E754d383'
  is: 0x
  says: called from the minter, mintTo does not revert
  data: '0x449a52f8000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintto-other
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: from another address mintTo reverts
  data: '0x449a52f8000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b645f432, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved from PQ-17 (rotate-signer-before-migrating) to PQ-19 (signed-mint-lost), INFORMATIONAL: the
    sole minter is also the default admin and the same minter role gates a direct mintTo that mints the same tokens,
    so the signed mint is a shortcut beside a direct call (patterns.md, choosing between patterns, step 3); moved
    in the sweep the lead asked for after sample #1987.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature recovers the signer via ecrecover and needs MINTER_ROLE (TokenERC20.sol:173-176); mintTo (167-168) mints on the role alone, which PQ-19 step 3 covers."
  claims: "fd80e6fa35d06f48f0625181b88d0d37dbd17c047d66a34eb0178f88d32af161"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the minter-role signer's ECDSA recovery read in verified source, the direct mintTo exercised both ways and the code-less minter are all checked at the block"
  claims: "db8fba3b146098f20913fda6e0392d74da0e66f725c77dd8f82e245e8a55160a"
related: [contract-b645f432-signed-shortcut-lost]
---

## What happens

This token mints on a request signed off chain by an account holding the minter role; an account with real code would not count. That same account can mint directly with mintTo, which needs only the minter role.

## Evidence

- [verify](https://etherscan.io/address/0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0#code) recovers the signer of a mint request and requires the minter role.
- [mintTo](https://etherscan.io/address/0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0#code) mints with only the minter role, no signature.

## Reviewer notes

### Mechanism

verify and ecdsa: the signed path needs an ecrecover signer with the minter role. minter, admin, signer-eoa: one minter, the same account as the default admin, no code. mintto, mintto-ok, mintto-other: mintTo requires the minter role; called from the minter it succeeds, from another address it reverts 'not minter.'.

### Checks

- Header facts: this address alone, at block 26,438,999; 450 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with real code: verify has none (check verify).
- Ruled out: a pause or cap on mintTo: mintto-ok shows the call succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: moved from PQ-17 (a stored minter signer) to PQ-19 after the sample of #1970 (#1987): the sole minter is also the default admin and the minter role gates a direct mint of the same tokens (patterns.md, choosing between patterns, step 3).
