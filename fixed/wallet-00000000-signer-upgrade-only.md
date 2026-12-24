---
id: wallet-00000000-signer-upgrade-only
format: 2
title: Smart wallet locks if its built-in signer key moves to real code first
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; it can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000057ade31957c141476ae5593aa6b4f4d8'
  name: Wallet
  code: verified
  code_url: https://etherscan.io/address/0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293#code
  proxy_of: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 29
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Upgrade the wallet to an implementation with a new signer key before moving the signer's account to real
  code.
evidence_level: source
checks:
- id: sig
  source: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  file: contracts/BaseWallet.sol
  line: 211
  has: 'return ecrecover(challenge, v, r, s) != SIGNER ? 1 : 0;'
  says: validateUserOp fails the operation unless the recovered address equals SIGNER
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: signer-imm
  source: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  file: contracts/BaseWallet.sol
  line: 40
  has: address immutable SIGNER;
  says: SIGNER is an immutable set at deployment of the implementation
  for:
  - evidence-1
  - justification
  - what
- id: signer-push
  bytecode: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  has: 7f00000000000000000000000000000000e0ead00ec49d0c061732eefdf9a5b1c41690600190
  says: the implementation's code holds 0x00000000e0ead00ec49d0c061732eefdf9a5b1c4 as the value compared after the
    call to precompile 1
  for:
  - evidence-1
- id: signer-code
  code: '0x00000000e0ead00ec49d0c061732eefdf9a5b1c4'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: gate-src
  source: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  file: contracts/Wallet.sol
  lines:
  - 47
  - 58
  has: revert(ACCESS_DENIED);
  says: walletAction runs the call only for the EntryPoint or the wallet itself and reverts for anyone else
  for:
  - evidence-2
  - justification
  - what
- id: gate-call
  call: '0x0000000057ade31957c141476ae5593aa6b4f4d8'
  data: '0x248b170100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000e0ead00ec49d0c061732eefdf9a5b1c4'
  reverts_with: My potions are too strong for you
  says: an empty multiCall sent directly by the signer reverts with the access-denied message
  for:
  - evidence-2
  - what
- id: entrypoint
  call: '0x0000000057ade31957c141476ae5593aa6b4f4d8'
  fn: ENTRY_POINT()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the wallet's EntryPoint is the ERC-4337 v0.6 EntryPoint
  for:
  - what
- id: upgrade-src
  source: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  file: contracts/BaseWallet.sol
  lines:
  - 142
  - 150
  has: function _authorizeUpgrade(address newImplementation) internal override onlyWalletOrEntryPoint {
  says: an upgrade is allowed only from the EntryPoint or the wallet, after a commitment to the new implementation
  for:
  - action
  - justification
  - what
- id: upgrade-gate
  source: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  file: contracts/BaseWallet.sol
  lines:
  - 89
  - 92
  has: require(msg.sender == address(ENTRY_POINT) || msg.sender == WALLET, ACCESS_DENIED);
  says: onlyWalletOrEntryPoint admits only the EntryPoint or the wallet itself
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000000057ade31957c141476ae5593aa6b4f4d8'
  is: '16282767475597956'
  says: the wallet holds about 0.0163 ETH
  for:
  - what
  - whose
- id: ens-owner-reverts
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: ownerOf(uint256)(address)
  args:
  - '0x2ec4cea1edffe3f027e14cd7201646730f46688b9fcb426b0c37619489cac416'
  reverts: true
  says: the ENS registrar's ownerOf for the wallet's ENS_ID reverts
  for:
  - evidence-3
- id: ens-available
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: available(uint256)(bool)
  args:
  - '0x2ec4cea1edffe3f027e14cd7201646730f46688b9fcb426b0c37619489cac416'
  is: 'true'
  says: that ENS name is available for anyone to register
  for:
  - notes
- id: ens-expires
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: nameExpires(uint256)(uint256)
  args:
  - '0x2ec4cea1edffe3f027e14cd7201646730f46688b9fcb426b0c37619489cac416'
  is: '1778486399'
  says: the name expired at 1778486399 (May 2026)
  for:
  - evidence-3
- id: multicall-ep-reverts
  call: '0x0000000057ade31957c141476ae5593aa6b4f4d8'
  data: '0x248b170100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  reverts: true
  says: an empty multiCall from the EntryPoint reverts
  for:
  - evidence-3
- id: commit-ep
  call: '0x0000000057ade31957c141476ae5593aa6b4f4d8'
  data: '0xf14fcbc80000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: commit(bytes32) from the EntryPoint returns without revert
  for:
  - evidence-3
- id: entrypoint-used
  bytecode: '0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293'
  has: '5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the code names EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the wallet does not ''work'' today; its EntryPoint calls revert on an expired
    ENS name, so it should say only commit and a 3.5-day upgrade still move the ETH (the card was edited after this
    answer)'
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 wallet with its signer in the code; re-labelled from fixed signers to a signer an upgrade
    replaces, PQ-17, INFORMATIONAL, funds-locked, unfixed: no-vouch. Reader''s correction after the refuter: the
    justification no longer says the wallet works today, and the card says that its calls through the EntryPoint
    already revert on an expired ENS name, so only a commitment and an upgrade 3.5 days later move its 0.016 ETH.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp accepts only the immutable SIGNER (211); walletAction admits the EntryPoint or the wallet (47-58), and the upgrade starts with an operation SIGNER signs."
  claims: "f9887e6b7ad2a86d3343c94d210af87e401efebb831ca574734f62558b64c77f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "skylenet:T-01a2a6e3-b5bb-74c1-a7b3-179be2882520, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer is the immutable SIGNER; EntryPoint v0.6 takes handleOps from a coded caller, so the signer can self-bundle and its wallet vouches; the direct call reverts, only the upgrade moves the ETH."
  claims: "b154bb612b85c41c17d79b36bc3aefb86660dad6fb177d7eed8397a426c64189"
related: []
---

## What happens

This wallet acts only through ERC-4337 operations signed by one ECDSA key set in its code. If that key's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293#code) accepts an operation only when the ECDSA signer equals the immutable SIGNER.
- [walletAction](https://etherscan.io/address/0x0dc6f6484b0af4b8b3157d13fe3db4b1f9a13293#code) lets only the EntryPoint or the wallet itself run calls; the signer's own call reverts.
- The wallet's calls from the EntryPoint revert at the block: the ENS name they read has [expired](https://etherscan.io/address/0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85), so only the upgrade path moves its ETH.

## Reviewer notes

### Mechanism

The proxy delegates to Wallet (BaseWallet). validateUserOp (BaseWallet.sol line 211), callable only by the EntryPoint v0.6, recovers the signature over the EIP-712 UserOpChallenge with ecrecover (all gas forwarded) and returns failure unless it equals the immutable SIGNER, 0x00000000e0ead00ec49d0c061732eefdf9a5b1c4 in the implementation's code. multiCall and deploy run behind walletAction (Wallet.sol lines 47-58): only the EntryPoint or the wallet itself. The UUPS upgrade is gated by onlyWalletOrEntryPoint and a commitment that waited 3.5 days or that three of four immutable guardians signed through commitWithSignatures, itself callable only by the EntryPoint or the wallet. So every act, a new key included, starts with a user operation that SIGNER signs. Under EIP-8151 an account with real code recovers to nothing; the signer can send handleOps itself, so its wallet runs first in the transaction and vouches. The wallet has had five user operations (EntryPoint nonce 5) and the signer EOA has sent 16 transactions. At the block the wallet's multiCall and deploy already revert through the EntryPoint, whoever signs: they read the owner of an ENS name that expired in May 2026. They work again once someone registers that name; until then the signer moves the ETH only by a commitment and an upgrade 3.5 days later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a direct call by the signer: multiCall from the signer reverts with the access-denied message.
- Ruled out: the guardians as a second path: commitWithSignatures is behind onlyWalletOrEntryPoint, so it also needs a user operation that SIGNER validates.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL with GAS, all remaining gas.
- Ruled out: an unused implementation: this proxy is bootstrapped (implementation slot set) and its EntryPoint nonce is 5.
- Ruled out: the signer already a contract: 0x00000000e0ead00e... has no code at the block.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
