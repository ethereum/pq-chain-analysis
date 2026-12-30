---
id: confidentialwrapper-ae0207c7-kms-decryption-proof
format: 2
title: "Confidential USDT wrapper pays any amount a forged KMS proof states"
status: confirmed
severity: MEDIUM
justification: "Forging 7 KMS keys releases the wrapped tokens; the fix is an upgrade by the Zama DAO that owns the wrapper."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  name: "ConfidentialWrapper"
  project: zama
  label:
  code: verified
  code_url: https://etherscan.io/address/0xae0207c757aa2b4019ad96edd0092ddc63ef0c50#code
  proxy_of: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
value:
  usd: 4340707
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the wrapper or its KMS verifier to accept only post-quantum signatures on decryption results."
evidence_level: source
checks:
- id: exposed-quorum
  tx: "0x09b0db75e108e34d965f8c0be3a12454bd617101cd9fd8581cbc52421005e438"
  to: "0xe978f22157048e5db8e5d07971376e86671672b2"
  ok: true
  says: "a successful cUSDC unwrap exposes signatures from seven members of this wrapper's KMS signer set"
  for: [what, justification, notes]
- id: impl
  storage: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000002abad2203eba104b52cf040cccfa100df15687f8"
  says: "the wrapper runs the verified ConfidentialWrapper implementation"
  for: [evidence-1, what]
- id: kms
  storage: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  slot: "0x9e7b61f58c47dc699ac88507c4f5bb9f121c03808c5676a8078fe583e4649702"
  is: "0x00000000000000000000000077627828a55156b04ac0dc0eb30467f1a552bb03"
  says: "the wrapper's stored KMS verifier is Zama's KMSVerifier"
  for: [evidence-2, what]
- id: fhe
  source: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  file: "@fhevm/solidity/lib/FHE.sol"
  lines: [9711, 9714]
  has: "IKMSVerifier($.KMSVerifierAddress).verifyDecryptionEIP712KMSSignatures("
  says: "checkSignatures asks the stored KMS verifier"
  for: [what, evidence-1]
- id: check
  source: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  file: "contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol"
  line: 161
  has: "FHE.checkSignatures(handles, cleartexts, decryptionProof);"
  says: "finalizeUnwrap accepts the cleartext amount only if the KMS signatures check passes"
  for: [what, evidence-1, justification]
- id: pay
  source: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  file: "contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol"
  line: 163
  has: "SafeERC20.safeTransfer(IERC20(underlying()), to, unwrapAmountCleartext * rate());"
  says: "finalizeUnwrap then pays the signed cleartext amount of the underlying token"
  for: [what, evidence-1, justification]
- id: public
  source: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  file: "contracts/ConfidentialWrapper.sol"
  lines: [479, 483]
  has: ") public virtual override whenNotPaused {"
  says: "finalizeUnwrap is public and cannot run while paused"
  for: [what, notes]
- id: wrap
  source: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  file: "contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol"
  lines: [110, 113]
  has: "euint64 wrappedAmountSent = _mint(to, FHE.asEuint64(SafeCast.toUint64(amount / rate())));"
  says: "wrap takes the depositor's tokens and mints confidential tokens"
  for: [whose, what]
- id: underlying
  call: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  fn: "underlying()(address)"
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: "the underlying token is USDT"
  for: [what, evidence-2]
- id: symbol
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "symbol()(string)"
  is: "USDT"
  says: "the underlying token's symbol"
  for: [what, evidence-2]
- id: decimals
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "decimals()(uint8)"
  is: 6
  says: "the underlying token uses 6 decimals to scale its balance"
  for: [evidence-2, whose]
- id: balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"]
  is: 4343337825044
  says: "the wrapper holds 4,343,338 USDT"
  for: [evidence-2, whose]
- id: paused
  call: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  fn: "paused()(bool)"
  is: false
  says: "the wrapper is not paused"
  for: [evidence-2]
- id: upgrade
  source: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  file: "contracts/ConfidentialWrapper.sol"
  line: 497
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}"
  says: "only the owner can upgrade the wrapper"
  for: [evidence-3, justification, action]
- id: owner
  call: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  fn: "owner()(address)"
  is: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  says: "the owner is the Zama DAO"
  for: [evidence-3, justification, action]
- id: dao-impl
  storage: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000058c1f7bc62bb63fb137bc8f6d8ea6321a0501d29"
  says: "the owner proxy runs the cited DAO implementation"
  for: [evidence-3, justification, action]
- id: dao-exec
  source: "0x58c1f7bc62bb63fb137bc8f6d8ea6321a0501d29"
  file: "src/core/dao/DAO.sol"
  lines: [272, 280]
  has: "function execute("
  says: "the owner is Aragon OSx's DAO, which calls other contracts through execute"
  for: [evidence-3]
- id: v-impl
  storage: "0x77627828a55156b04ac0dc0eb30467f1a552bb03"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000920e494dda62c2e07fdc23434c6b5084c218da43"
  says: "the KMSVerifier runs the verified v0.4.0 implementation"
  for: [what]
- id: v-ecdsa
  source: "0x920e494dda62c2e07fdc23434c6b5084c218da43"
  file: "contracts/KMSVerifier.sol"
  line: 423
  has: "address signerRecovered = ECDSA.recover(message, signature);"
  says: "the verifier recovers each KMS signature with ECDSA"
  for: [what, justification]
- id: v-no1271
  source: "0x920e494dda62c2e07fdc23434c6b5084c218da43"
  file: "contracts/KMSVerifier.sol"
  line: 417
  has: "It does not support contract signature (EIP-1271)."
  says: "the recovery has no ERC-1271 path"
  for: [what]
- id: v-registered
  source: "0x920e494dda62c2e07fdc23434c6b5084c218da43"
  file: "contracts/KMSVerifier.sol"
  line: 362
  has: "if (!PROTOCOL_CONFIG.isKmsSignerForContext(kmsContextId, signerRecovered)) {"
  says: "a recovered address that is not a registered signer makes the check revert"
  for: [what]
- id: v-quorum
  source: "0x920e494dda62c2e07fdc23434c6b5084c218da43"
  file: "contracts/KMSVerifier.sol"
  line: 370
  has: "if (uniqueValidCount >= threshold) {"
  says: "the check passes once the threshold of distinct registered signers is reached"
  for: [what, justification]
- id: v-threshold
  call: "0x77627828a55156b04ac0dc0eb30467f1a552bb03"
  fn: "getThreshold()(uint256)"
  is: 7
  says: "the decryption threshold is 7"
  for: [what, justification]
- id: v-signers
  call: "0x77627828a55156b04ac0dc0eb30467f1a552bb03"
  fn: "getKmsSigners()(address[])"
  is: ["0xe9f7ecff21a2e0ca58ea26ae869fef38ab49ed6f", "0xdc472efa1642d5afb684aaaa546e22fb24aab965", "0xbf05c17beb0bf2f2c78cd491a53a148e035279c3", "0x915055c5f05c0d88bcdf1e3dfba18abd2a18350f", "0x41b19eb4585450db79ac03ba9503106ec7895905", "0x6e5f02cd4b33f0cf4ed5326ac9ee25e5aa8c4921", "0x966188a1f697f6a1b5cfa51495dd8a8a7b5cdb8d", "0x5d0e7033774dd43ee546d49b72bd0b561e52f7c8", "0xdfc9dcb3d206aa164770874f36a4b5ad2ee5194f", "0x7c5eeb4d8ced0101799b8cc212ee874097364f58", "0x7c17be232e5968bda9516478b798b9e90d013fcc", "0x6016dca5e91e62826e3fea1fb0a763602dc1e385", "0xb7978e602d2af68258da614af949e014bf0de0eb"]
  says: "13 KMS signers are registered"
  for: [what]
- id: team
  source: "0x2abad2203eba104b52cf040cccfa100df15687f8"
  file: "contracts/fhevm/ZamaConfig.sol"
  lines: [9, 11]
  has: "which are deployed & maintained by Zama"
  says: "the verified source names Zama as the team that deploys and maintains the FHEVM config and KMS verifier this wrapper uses"
  for: [project]
- id: dao-exec-6
  call: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  fn: "hasPermission(address,address,bytes32,bytes)(bool)"
  args: ["0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3", "0xbc860b6a4c860c5424b84a056e53acfb2c99a38f", "0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d", "0x"]
  is: true
  says: "this multisig may make the DAO call other contracts"
  for: [action, justification, notes]
- id: dao-exec-6-need
  call: "0xbc860b6a4c860c5424b84a056e53acfb2c99a38f"
  fn: "multisigSettings()(bool,uint16)"
  is: [false, 3]
  says: "it needs three approvals"
  for: [action, justification, notes]
- id: dao-exec-6-members
  call: "0xbc860b6a4c860c5424b84a056e53acfb2c99a38f"
  fn: "addresslistLength()(uint256)"
  is: 6
  says: "and has six members"
  for: [notes, action]
- id: dao-exec-17
  call: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  fn: "hasPermission(address,address,bytes32,bytes)(bool)"
  args: ["0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3", "0xe43c73aab2b6abbad6d0461997ce1cfea5abe66f", "0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d", "0x"]
  is: true
  says: "so may this one"
  for: [notes, action]
- id: dao-exec-17-need
  call: "0xe43c73aab2b6abbad6d0461997ce1cfea5abe66f"
  fn: "multisigSettings()(bool,uint16)"
  is: [false, 9]
  says: "it needs nine approvals"
  for: [notes, action]
- id: dao-exec-17-members
  call: "0xe43c73aab2b6abbad6d0461997ce1cfea5abe66f"
  fn: "addresslistLength()(uint256)"
  is: 17
  says: "and has 17 members"
  for: [notes, action]
- id: dao-exec-other
  call: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  fn: "hasPermission(address,address,bytes32,bytes)(bool)"
  args: ["0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3", "0x000000000000000000000000000000000000dead", "0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d", "0x"]
  is: false
  says: "an unrelated account may not"
  for: [notes]
- id: dao-acts
  logs: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  topic: "0xd4e57c2049f004fb297ef78591cd409503ceb6b2c722d7ffed032fc99e5f3b58"
  topics: ["0x000000000000000000000000bc860b6a4c860c5424b84a056e53acfb2c99a38f"]
  from: 26584730
  to: 26584730
  count: 1
  says: "the multisig of six made the DAO act in block 26,584,730: it is live"
  for: [notes, action]
- id: dao-upgrades
  call: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  data: "0x4f1ef2860000000000000000000000002abad2203eba104b52cf040cccfa100df15687f800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  is: "0x"
  says: "called by the DAO, the wrapper takes an upgrade"
  for: [action, justification, notes]
- id: other-upgrades
  call: "0xae0207c757aa2b4019ad96edd0092ddc63ef0c50"
  data: "0x4f1ef2860000000000000000000000002abad2203eba104b52cf040cccfa100df15687f800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "called by another account, it refuses"
  for: [notes]
- id: dao-upgrades-verifier
  call: "0x77627828a55156b04ac0dc0eb30467f1a552bb03"
  data: "0x4f1ef286000000000000000000000000920e494dda62c2e07fdc23434c6b5084c218da4300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3"
  is: "0x"
  says: "called by the DAO, the KMS verifier takes an upgrade too"
  for: [action, notes]
- id: other-upgrades-verifier
  call: "0x77627828a55156b04ac0dc0eb30467f1a552bb03"
  data: "0x4f1ef286000000000000000000000000920e494dda62c2e07fdc23434c6b5084c218da4300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "called by another account, it refuses"
  for: [notes]
sources:
- who: "parithosh:01a257b2-5531"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-c43b-7086-b9f3-081fb774a771, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: finalizeUnwrap pays the signed cleartext without checking the burned amount; the pinned reads and cited transaction establish seven exposed KMS signers and an owner-controlled upgrade path."
  claims: "1cc781473d5aeed2bcb2cb9a35ebd1a61ee18921905c805e6983eaea58f17d59"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source's ZamaConfig.sol names Zama as the team that deploys and maintains the FHEVM config and KMS verifier, and every other claim re-ran ok at the block."
  claims: "e1cf90a0dad258f43cd08d7d1a824743ec98b27b89f3584593f7a1ddab52f110"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: the DAO that owns the USDT wrapper (3-of-6 or 9-of-17 multisigs, read) upgrades wrapper and KMS verifier; others refused with real errors. whose=users via wrap, balance."
  claims: "ef554e9a7b9376d60a7dec942f9a0e35bd8a7025b4c3ab05191477ef80f5bbdf"
related:
- kmsverifier-77627828-kms-committee-ecdsa
- confidentialwrapper-ae0207c7-sender-gas-limits
---

## What happens

This wrapper holds USDT that users wrapped into confidential tokens. finalizeUnwrap pays the USDT amount stated in a decryption result signed by 7 of Zama's 13 KMS keys, all ECDSA. With a quantum computer, forging 7 keys lets someone unwrap more than they wrapped, up to all it holds.

## Evidence

- [finalizeUnwrap](https://etherscan.io/address/0x2abad2203eba104b52cf040cccfa100df15687f8#code) checks the KMS signatures on the decrypted amount, then pays that amount of the underlying token.
- The wrapper holds 4,343,338 USDT, is not paused, and stores Zama's [KMSVerifier](https://etherscan.io/address/0x77627828a55156b04ac0dc0eb30467f1a552bb03#code) as its verifier.
- Only its owner, the [Zama DAO](https://etherscan.io/address/0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3), can upgrade the wrapper.

## Reviewer notes

### Mechanism

Proxy to ConfidentialWrapper (0x2abad220). unwrap burns the caller's confidential tokens and records a request whose amount is an encrypted handle. finalizeUnwrap (public, whenNotPaused) takes a cleartext amount and a decryption proof, calls FHE.checkSignatures over the handle and that cleartext, which asks the stored KMSVerifier, then transfers cleartext times rate() of USDT to the requester. The verifier accepts 7 distinct registered signers of 13, each recovered with ECDSA. Forging 7 keys lets someone finalize a small unwrap with a larger amount, up to the wrapper's balance.

### Checks

- eth_getCode at block 26,588,000: 170 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x2abad2203eba104b52cf040cccfa100df15687f8
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3
- Sourcify/Blockscout for 0x2abad2203eba104b52cf040cccfa100df15687f8: verified, name ConfidentialWrapper
- value at block 26,588,000: 0.00 ETH + 2 priced tokens = $4,340,707
- Ruled out: a check of the cleartext against the burnt amount outside the proof: finalizeUnwrap trusts the signed cleartext (lines 144-163).
- Ruled out: a fix by rotating the KMS keys: a new signer set is still ECDSA; the wrapper owner can upgrade its verification.
- Ruled out as a fix: the pauser can stop finalizeUnwrap (whenNotPaused), but a pause locks honest unwraps too; it is not a fix.
- The verifier's own card covers the KMS committee; this card covers what this wrapper pays.
- Who can make the DAO act (checks dao-exec): the multisig 0xbc860b6a, three of six members, or 0xe43c73aa, nine of 17. No other account holds the permission: the logs of the DAO's grants and revocations name one more, 0x01e2580d, revoked in block 23,790,777. The first made it act in block 26,584,730, among others.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: filed for issue #375; the address list comes from CPerezz:01a257f1's research (zama-ai/protocol-apps, docs/addresses/mainnet/ethereum.md at b179362e).
- 2026-12-30: who can make the DAO act, and that its call upgrades the wrapper and the verifier, are shown (#6552).
