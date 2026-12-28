---
id: ethenaminting-7f498db1-rotate-signer-before-migrating
format: 2
title: MegaUSD minting refuses order signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; a benefactor can delegate a new signer or sign through ERC-1271.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  name: EthenaMinting
  code: verified
  code_url: https://etherscan.io/address/0x7f498db12682dde784cb30a4a5b8e93e4854ae16#code
  copies: 1
  upgradeable: 'no'
  admin: '0x954f9b8e90a951b28867a76e5d00ad745c04e5dc'
value:
  usd: 20
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell benefactors to replace a delegated signer, or to make sure new code answers ERC-1271, before moving
  that account to real code.
evidence_level: source
checks:
- id: name
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: contracts/EthenaMinting.sol
  line: 22
  has: contract EthenaMinting is
  says: the verified contract is EthenaMinting
  for:
  - name
- id: ecdsa
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: contracts/EthenaMinting.sol
  line: 509
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: an EIP712 order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: contracts/EthenaMinting.sol
  line: 510
  has: signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED
  says: the recovered address must be the benefactor or a signer it delegated
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: contracts/EthenaMinting.sol
  lines:
  - 514
  - 518
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes) != EIP1271_MAGICVALUE
  says: the EIP1271 signature type asks the benefactor itself through ERC-1271
  for:
  - action
  - justification
  - what
- id: ozzero
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: OpenZeppelin 4.9 ECDSA treats an empty recovery as an invalid signature
  for:
  - what
- id: setdel
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: contracts/EthenaMinting.sol
  lines:
  - 354
  - 356
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegated signer by a direct call
  for:
  - action
  - justification
  - what
- id: confirm
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: contracts/EthenaMinting.sol
  lines:
  - 360
  - 365
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed signer accepts the delegation itself
  for:
  - action
  - justification
- id: remove
  source: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  file: contracts/EthenaMinting.sol
  lines:
  - 369
  - 370
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor revokes a delegated signer by a direct call
  for:
  - action
- id: usde
  call: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  fn: usde()(address)
  args: []
  is: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  says: the stablecoin this contract mints
  for:
  - what
- id: usdm
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: name()(string)
  args: []
  is: MegaUSD
  says: that stablecoin is MegaUSD
  for:
  - what
- id: wl
  call: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 'true'
  says: a benefactor is whitelisted at the block
  for:
  - what
- id: minter
  call: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x53503785bab491d7078995df8a4de1cf5918e999'
  is: 'true'
  says: an account holds MINTER_ROLE at the block
  for:
  - what
- id: usdccfg
  call: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  fn: tokenConfig(address)(uint8,bool,uint128,uint128)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - 0
  - true
  - '1000000000000000000000000'
  - '1000000000000000000000000'
  says: USDC is an active collateral with per-block limits
  for:
  - what
- id: custodian
  call: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  fn: isCustodianAddress(address)(bool)
  args:
  - '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  is: 'true'
  says: this contract is a custodian, so a route to itself is valid
  for:
  - notes
- id: global
  call: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  fn: globalConfig()(uint128,uint128)
  args: []
  is:
  - '10000000000000000000000000'
  - '10000000000000000000000000'
  says: the global per-block mint and redeem limits are set above zero
  for:
  - what
- id: mintok
  tx: '0x8ed96e19c173ff2e82f9a8967f5487a9c2652a46f29ae13de977f2bae528951d'
  to: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  ok: true
  says: a mint through a signed order succeeded
  for:
  - evidence-2
  - whose
- id: mintlogs
  logs: '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  topic: '0x29ee92e51cda311463f5c9ef98c54824a4bebe45e689c37da35edc774585d437'
  from: 23926600
  to: 23928599
  count: 2
  has: 0000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00
  says: two Mint events for the benefactor, each taking 10 USDC of collateral
  for:
  - evidence-2
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f498db12682dde784cb30a4a5b8e93e4854ae16'
  is: '20000000'
  says: the contract holds 20 USDC, the collateral of those two mints
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f498db1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthenaMinting (MegaUSD), verified on Sourcify: orders need an OpenZeppelin 4.9 ECDSA signature
    from the benefactor or a signer it delegated; a separate ERC-1271 path asks only the benefactor, so a delegated
    signer with real code stops counting until the benefactor redelegates. LOW to INFORMATIONAL migration notice
    (PQ-17), candidate. Refuter agrees; verify_card accepted. Open: whether any delegated signer is accepted at
    the block.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder recovers the order signer with ECDSA and accepts the benefactor or its delegate (ecdsa, match); benefactors have an ERC-1271 path and can redelegate (erc1271, setdel)"
  claims: "ecf0b3c2e8d8159958b55ceee08b659226ef1379d1093898bb58397dc68d1554"
related: []
---

## What happens

This contract mints and redeems MegaUSD when a whitelisted benefactor, or a signer it delegated, signs the order with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Benefactors can delegate a new signer or sign by ERC-1271.

## Evidence

- [verifyOrder](https://repo.sourcify.dev/1/0x7f498db12682dde784cb30a4a5b8e93e4854ae16) recovers the order signer with ECDSA and accepts the benefactor or a signer it delegated.
- [A mint on 2025-12-02](https://etherscan.io/tx/0x8ed96e19c173ff2e82f9a8967f5487a9c2652a46f29ae13de977f2bae528951d) took 10 USDC from a benefactor's signed order.

## Reviewer notes

### Mechanism

mint, mintWETH and redeem are callable only by holders of MINTER_ROLE or REDEEMER_ROLE (lines 238, 274, 312) and each calls verifyOrder. verifyOrder (lines 501-540) takes a signature type chosen by the submitter. EIP712: OpenZeppelin 4.9 ECDSA.recover (reverts on a zero result, ECDSA.sol lines 88-92 and 139-141), then the recovered address must equal order.benefactor or have delegatedSigner[signer][benefactor] == ACCEPTED (line 510). EIP1271: asks order.benefactor isValidSignature(bytes32,bytes) (lines 514-518); this is a separate path chosen by the submitter, not a code-first check, and it asks only the benefactor, never a delegated signer. A benefactor sets a delegate with setDelegatedSigner (lines 354-357), the delegate accepts with confirmDelegatedSigner (360-366), and removeDelegatedSigner revokes it (369-372); all are direct calls with no admin. Then the benefactor must be whitelisted, beneficiary approved, stable price limits, expiry. At block 26438999 the path is live: benefactor 0x3aa3fd1b... is whitelisted, 0x53503785... holds MINTER_ROLE, USDC is active with per-block limits, the global limits are set, this contract is a custodian, and two mints succeeded on 2025-12-02.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call doing the same act: mint and redeem require MINTER_ROLE or REDEEMER_ROLE and always call verifyOrder (lines 238, 245, 312, 319); a benefactor has no unsigned path.
- Ruled out: PQ-15: the order signature is checked in the same call that uses it, so nobody acts on it beforehand.
- Ruled out: a benefactor with real code: the EIP1271 signature type asks the benefactor through ERC-1271 (lines 514-518), so it keeps signing if its new code answers isValidSignature(bytes32,bytes); a delegated signer has no such path.
- Ruled out: something breaking with nobody migrating: the recovery goes through Solidity ecrecover with all gas, and the dossier lists no replay that fails.
- Ruled out: a failed transaction 0x87d3c90d... reverted with InvalidRoute, after verifyOrder passed; it is not an EIP-8151 effect.
- Ruled out: copies: the dossier lists none.

### Questions

- Does any benefactor have an accepted delegated signer at block 26438999 (DelegatedSignerAdded logs since deployment), and is that signer an account without real code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setDelegatedSigner is self-scoped, each caller only writes its own delegatedSigner[_][msg.sender] entry; no authorization bypass. Holds (the open question above is about which delegate is currently accepted, a separate matter from this setter's gating).
