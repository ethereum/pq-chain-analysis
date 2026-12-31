---
id: safe-9e475717-wallet-owner-keys
format: 2
title: "Two forged owner keys take this Safe's ETH and its validators' stake"
status: candidate
severity: MEDIUM
justification: "Two of three forged owners take its ETH and its validators' stake; they can be swapped for post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9e475717ff8226ab919e6a45bd010f96cab7a756"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9e475717ff8226ab919e6a45bd010f96cab7a756#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 196293
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add post-quantum signer contracts as owners and remove the ECDSA owner keys and the passkey owner."
evidence_level: executed
primitive: ecrecover
checks:
- id: owners
  call: "0x9e475717ff8226ab919e6a45bd010f96cab7a756"
  fn: "getOwners()(address[])"
  is: ["0x2bab2602f848efe5e51f9e8bc183e30e06068cdb", "0xafe0e6b9eda7ba01309137f347b604466cc6e646", "0x36741ada5d099518262d9e284c4eba9071d99288"]
  says: "the Safe has 3 owner(s): 0x2bab2602, 0xafe0e6b9, 0x36741ada"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0x9e475717ff8226ab919e6a45bd010f96cab7a756"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "a transaction needs two owner approvals"
  for: [what, justification]
- id: signer-1
  bytecode: "0x2bab2602f848efe5e51f9e8bc183e30e06068cdb"
  has: "000000000000000000000000c2b78104907f722dabac4c69f826a522b2754de4"
  says: "owner 0x2bab2602 is a Safe WebAuthn signer proxy whose code fixes its verifiers word (0xc2b78104 only)"
  for: [what, evidence-2]
- id: verifier-first
  call: "0xc2b78104907f722dabac4c69f826a522b2754de4"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d4ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "Daimo's P256Verifier, which answers first, returns 1 for a valid P-256 signature at the block"
  for: [evidence-2, notes]
- id: signer-key
  call: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  fn: "getSigner(uint256,uint256,uint176)(address)"
  args: ["0x757250f6bed84175aaffde564e92e0f20de7e1ada29066186cc68f2b1eb42484", "0xa4f5869de7cde6c048f50e06f64363afd5e666dadab170aa1efadb64d6c9ccf2", "0x000000000000000000000000c2b78104907f722dabac4c69f826a522b2754de4"]
  is: "0x2bab2602f848efe5e51f9e8bc183e30e06068cdb"
  says: "the Safe signer factory derives this owner from that P-256 public key and Daimo's verifier"
  for: [what, evidence-2]
- id: p256-precompile-first
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/libraries/P256.sol"
  line: 156
  has: "success = verifySignatureAllowMalleability(IP256Verifier(precompileVerifier), message, r, s, x, y);"
  says: "the signer tries the precompile word first"
  for: [what, evidence-2]
- id: p256-fallback
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/libraries/P256.sol"
  line: 165
  has: "success = verifySignatureAllowMalleability(IP256Verifier(fallbackVerifier), message, r, s, x, y);"
  says: "and the fallback verifier when that fails"
  for: [what, evidence-2]
- id: webauthn
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/SafeWebAuthnSignerSingleton.sol"
  line: 21
  has: "success = WebAuthn.verifySignature(message, signature, WebAuthn.USER_VERIFICATION, x, y, verifiers);"
  says: "the signer accepts a WebAuthn assertion checked as a P-256 signature against its stored key"
  for: [what, evidence-2]
- id: erc1271
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "the Safe asks a contract owner through isValidSignature, so a post-quantum signer contract can be an owner"
  for: [what, action, evidence-1]
- id: add-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 58
  has: "function addOwnerWithThreshold(address owner, uint256 _threshold) public authorized {"
  says: "the owners can add an owner and set the threshold"
  for: [justification, action, evidence-3]
- id: remove-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 78
  has: "function removeOwner(address prevOwner, address owner, uint256 _threshold) public authorized {"
  says: "and remove one"
  for: [justification, action, evidence-3]
- id: self-only
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/common/SelfAuthorized.sol"
  line: 10
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "both run only as the Safe calling itself, which takes the owners' threshold"
  for: [justification, evidence-3]
- id: singleton
  storage: "0x9e475717ff8226ab919e6a45bd010f96cab7a756"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy runs singleton 0x41675c09 (1.4.1)"
  for: [notes]
- id: modules
  call: "0x9e475717ff8226ab919e6a45bd010f96cab7a756"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x9e475717ff8226ab919e6a45bd010f96cab7a756"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no transaction guard is set"
  for: [notes]
- id: ecrecover
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an EOA owner approves with a signature checked by ecrecover"
  for: [what, justification, evidence-3]
- id: eoa-1
  code: "0xafe0e6b9eda7ba01309137f347b604466cc6e646"
  is: "empty"
  says: "owner 0xafe0e6b9 has no code: an ECDSA key"
  for: [what, justification]
- id: eoa-2
  code: "0x36741ada5d099518262d9e284c4eba9071d99288"
  is: "empty"
  says: "owner 0x36741ada has no code: an ECDSA key"
  for: [what, justification]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9e475717ff8226ab919e6a45bd010f96cab7a756"]
  is: "26922223974000000000"
  says: "the Safe holds 26.92 ETH"
  for: [what, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/9e475717.tsv"
  says: "the Safe's 4 active validators at the block, with 128 ETH; the credentials name this Safe"
  for: [what, evidence-3, justification, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "two test keys order all 4 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, justification, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27920-bd92-773c-b9e2-2c0699a66576, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 owners at threshold 2, two accounts without code approved through ecrecover and one the signer factory's proxy for a P-256 key and Daimo's verifier; the passkey alone moves nothing. The owners add and remove owners only through the Safe calling itself, so the fix is their own migration: MEDIUM. PQ-12 is the wallet-owner pattern and quantum-exposure its category. No other card covers this address."
  claims: "75838222bdbb643b072f05ecfa176682fa515c6ae8b2931998adab8681c87b99"
related: [p256verifier-c2b78104-p256-verifier]
---

## What happens

This Safe runs what two of its three owners approve: two ECDSA keys and one P-256 passkey. A quantum attacker who forges two takes the 27 ETH it holds. It can also order the Safe's validators to exit, and their 128 ETH then arrives in the Safe three to five weeks later.

## Evidence

- The [Safe](https://etherscan.io/address/0x9e475717ff8226ab919e6a45bd010f96cab7a756) needs 2 of 3 owners; 2 are accounts without code and one is a passkey signer.
- Owner 0x2bab2602 is a [passkey signer](https://etherscan.io/address/0x4e27b51350e6c2083ee19011120f50dafec5ca50#code) checked as P-256; it uses Daimo's verifier only.
- The [active validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/9e475717.tsv) pay out to this Safe. On a fork, two test keys as owners order [all 4](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; with one key fewer it's refused.

## Reviewer notes

### Mechanism

execTransaction runs once 2 owner approvals check out. An EOA owner's approval is recovered with ecrecover; a contract owner is asked through isValidSignature (Safe.sol 315). Passkey owner(s) 0x2bab2602f848efe5e51f9e8bc183e30e06068cdb are Safe WebAuthn signer proxies: each fixes its key x, y and a verifiers word in its code and checks a WebAuthn assertion as a P-256 signature (SafeWebAuthnSignerSingleton 21; P256.sol 153-165). It calls Daimo's P256Verifier only. A quantum attacker who derives a key from its stored public key signs as that owner. addOwnerWithThreshold and removeOwner run only as the Safe calling itself, so the owners can add a post-quantum signer contract and drop the old owners: MEDIUM, the owners migrating. The passkey owner 0x2bab2602f848efe5e51f9e8bc183e30e06068cdb alone moves nothing: the threshold also needs ECDSA owners, so the card rests on the ECDSA owner set (whatever its threshold), and the passkey is named here.

The Safe is also the withdrawal address of 4 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. Nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

The beacon chain's part follows from its spec; it wasn't run.

### Checks

- `value.usd` is the stake the run orders out, 128.04 ETH at $1,533.11 (census ruling on #209, 2026-12-31). The Safe itself holds 26.92 ETH.
- The passkey signers and their verifiers words come from the signer factory's Created logs (an explorer lead) and are read here from each signer's code.
- The Safe Transaction Service lists the Safes these signers own, a lead; owners and threshold are read here on chain.
- Safe proxy: slot 0 at block 26,620,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- value at block 26,620,000: 26.83 ETH + 0 priced tokens = $40,096
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, not re-run here. No owner paid. 0x399b32b4 paid in 32.8 ETH and the stake of two validators, 0x0ef01832 the stake of the other two, with ETH from 0x399b32b4. Neither is an owner. 0x0ef01832 sends the Safe's transactions and once sent an owner 0.01 ETH, but that owner never sent a transaction. So nothing shows whose the money is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: judgment written for #2726; proposed MEDIUM.
- 2026-12-31: the validators' stake added, and every state read again at block 26,738,500 (#6709).
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
