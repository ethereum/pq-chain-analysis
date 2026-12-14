---
id: multicalldeploy-9129211e-sender-gas-limits
format: 2
title: Wallet deployments sent by the relayer run out of gas after EIP-8151
status: candidate
severity: LOW
justification: The sender's limit leaves 34 gas; the change adds 200 to 3,100 to each recovery the signature check
  makes.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  name: MultiCallDeploy
  project: immutable
  code: verified
  code_url: https://etherscan.io/address/0x9129211efecaf4a1cd76104f5a4082220a783078#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the relayer re-estimate the gas limit it sends these wallet deployments with under EIP-8151.
evidence_level: source
checks:
- id: tx
  tx: '0xea8d49317855f5afc66a977c0d69c5a56c4cf9bd387199c5d36723aef21c0e95'
  to: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  ok: true
  says: the relayer's transaction went to this address in block 26,412,349 with a 256,948 gas limit and succeeded,
    using 245,834
  for:
  - evidence-2
  - justification
  - what
- id: prior-block
  call: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  from: '0xa45a81ea5ae3ad978c176a6e54e41df1cff4df3a'
  at: 26412348
  data: '0x92b2e91b00000000000000000000000058c20fe41c23e2034ff0a498076ac7dc3457f2c80000000000000000000000008fd900677aabcbb368e0a27566ccd0c7435f19263bfcfd23df6247e1f218a8d91090ae20bc54ba345b35636e1ed5e08e5b8db0820000000000000000000000008fa5088df65855e0daf87fa6591659893b24871d00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000474873cc9bef6aaa15cc98d006bbabd00d97e34c00000000000000000000000000000000000000000000000000000000003d09000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a1000200017f1542be6a7db8dd7b258ea7a04bc7e44e15951f45de340340783deb8db1de5b2fe5f5b52324775dd39b930258e4b9cac55d6123732918abd7d9b6a85c1051ac1b020201cff469e561d9dce5b1185cd2ac1fa961f8fbde610043d60cead37605bed07c5d2524057e7cf58c0c4b5d0ddf1312e071d67ed71c48b9497034b898f887ddbf6aae1d849c69b5ec5cdca7c4c7793332e54b05ea7f76e11b020300000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the same calldata succeeds at the block before at the node's default gas
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: depends-on-signer
  call: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  from: '0xa45a81ea5ae3ad978c176a6e54e41df1cff4df3a'
  at: 26412348
  data: '0x92b2e91b00000000000000000000000058c20fe41c23e2034ff0a498076ac7dc3457f2c80000000000000000000000008fd900677aabcbb368e0a27566ccd0c7435f19263bfcfd23df6247e1f218a8d91090ae20bc54ba345b35636e1ed5e08e5b8db0820000000000000000000000008fa5088df65855e0daf87fa6591659893b24871d00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000474873cc9bef6aaa15cc98d006bbabd00d97e34c00000000000000000000000000000000000000000000000000000000003d09000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a1000200017f1542be6a7db8dd7b258ea7a04bc7e44e15951f45de340340783deb8db1de5b2fe5f5b52324775dd39b930258e4b9cac55d6123732918abd7d9b6a85c1051ac1b020201cff469e561d9dce5b1185cd2ac1fa961f8fbde610043d60cead37605bed07c5d2524057e7cf58c0c4b5d0ddf1312e071d67ed71c48b9497034b898f887ddbf6aae1d849c69b5ec5cdca7c4c7793332e54b05ea7f76e11b020300000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: 'ModuleAuth#_signatureValidation: INVALID_SIGNATURE'
  says: the same call fails when the signer contract holds another key, so the bundle's success depends on that
    key's recovery
  for:
  - what
- id: deploy-log
  logs: '0x8fa5088df65855e0daf87fa6591659893b24871d'
  topic: '0x195bcaf5c86c75410014291983a0bc0b60a4ae2874ff863699229144c361a216'
  topics:
  - '0x00000000000000000000000058c20fe41c23e2034ff0a498076ac7dc3457f2c8'
  from: 26412349
  to: 26412349
  count: 1
  says: in that block the factory announced the creation of the transaction's wallet address, the one this contract
    deployed
  for:
  - what
- id: relayer-entry
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 55
  has: function deployAndExecute(address cfa, address _mainModule, bytes32 _salt, address factory,  IModuleCalls.Transaction[]
    calldata _txs, uint256 _nonce, bytes calldata _signature) external onlyRole(EXECUTOR_ROLE)
  says: the entry point the transaction called, open only to accounts holding the executor role
  for:
  - evidence-1
  - what
- id: relayer-deploy
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 65
  has: address ret = IFactory(factory).deploy(_mainModule, _salt);
  says: this contract deploys the wallet through the factory it is given
  for:
  - notes
- id: relayer-pass
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 67
  has: IModuleCalls(ret).execute(_txs, _nonce, _signature);
  says: it then calls the wallet's execute with the bundle as a plain call, setting no gas limit
  for:
  - action
  - evidence-1
  - what
- id: relayer-bundle
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 11
  has: This contract is bundles the wallet deployment and the users first write transaction into a single transaction.
  says: the source says it bundles a wallet's deployment and the user's first transaction
  for:
  - what
- id: relayer-service
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 12
  has: Contract usage is intended for the submitter inside the relayer service
  says: the source says the relayer service's submitter sends these bundles
  for:
  - action
  - what
- id: executor
  call: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xa45a81ea5ae3ad978c176a6e54e41df1cff4df3a'
  is: true
  says: the transaction's sender holds the executor role at the block, so the path is open to it
  for:
  - notes
- id: signer-recover
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/utils/SignatureValidator.sol
  line: 76
  has: signer = ecrecover(_hash, v, r, s);
  says: the signer contract recovers its key with ecrecover
  for:
  - evidence-3
  - what
- id: signer-compare
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/signer/ImmutableSigner.sol
  line: 102
  has: if (recoverSigner(_hash, _signature) == primarySigner) {
  says: it answers the magic value only when the recovered address is its stored primary signer
  for:
  - evidence-3
  - what
- id: signer-value
  call: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  fn: primarySigner()(address)
  is: '0x71639470d21d69456d6e98e7cc877aba671ab7fa'
  says: the stored signer at the block is 0x71639470, the account this bundle's inner signature recovers
  for:
  - evidence-3
- id: signer-code
  code: '0x71639470d21d69456d6e98e7cc877aba671ab7fa'
  is: empty
  says: the recovered account has no code, so EIP-8151 still recovers it
  for:
  - evidence-3
- id: wallet-accepts
  call: '0x58c20fe41c23e2034ff0a498076ac7dc3457f2c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xc2e501abbfe2c622318a2053496cb2fcfb0cbdba7b20e8f494cdda31952e6fac'
  - '0x000200017f1542be6a7db8dd7b258ea7a04bc7e44e15951f45de340340783deb8db1de5b2fe5f5b52324775dd39b930258e4b9cac55d6123732918abd7d9b6a85c1051ac1b020201cff469e561d9dce5b1185cd2ac1fa961f8fbde610043d60cead37605bed07c5d2524057e7cf58c0c4b5d0ddf1312e071d67ed71c48b9497034b898f887ddbf6aae1d849c69b5ec5cdca7c4c7793332e54b05ea7f76e11b0203'
  is: '0x1626ba7e'
  says: the wallet answers the ERC-1271 magic value for this bundle's signature at the block
  for:
  - what
- id: signer-accepts
  call: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3499be26a72689bc1690f3e4f0fc0bf2372c4847ff8e992284658101c0eb31f3'
  - '0xd60cead37605bed07c5d2524057e7cf58c0c4b5d0ddf1312e071d67ed71c48b9497034b898f887ddbf6aae1d849c69b5ec5cdca7c4c7793332e54b05ea7f76e11b02'
  is: '0x1626ba7e'
  says: the signer contract accepts this bundle's inner signature for the digest the wallet passes it
  for:
  - notes
- id: wallet-module
  storage: '0x58c20fe41c23e2034ff0a498076ac7dc3457f2c8'
  slot: '0x58c20fe41c23e2034ff0a498076ac7dc3457f2c8'
  is: '0xc2d54e4d795469f8616612cc343af078a892f36f'
  says: the wallet delegates to module 0xc2d54e4d at the block
  for:
  - notes
- id: wallet-image
  call: '0x58c20fe41c23e2034ff0a498076ac7dc3457f2c8'
  fn: imageHash()(bytes32)
  is: '0x3bfcfd23df6247e1f218a8d91090ae20bc54ba345b35636e1ed5e08e5b8db082'
  says: the wallet's stored image hash at the block is the salt this contract deployed it with
  for:
  - what
- id: relayer-code
  code: '0xa45a81ea5ae3ad978c176a6e54e41df1cff4df3a'
  is: empty
  says: the sender of the transaction is an account without code, which sets its own gas limit
  for:
  - what
- id: first-signer-code
  code: '0x424ea25fcc1f4e509f5eee13d6193ebf17ed881e'
  is: empty
  says: the other account the signature recovers has no code either
  for:
  - notes
- id: team
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 1
  has: Copyright (c) Immutable Pty Ltd 2018 - 2023
  says: the verified source of this contract is Immutable's
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: on every successful recovery the precompile charges 3,100 gas for a cold address or 200 for a warm one on
    top of the base 3,000
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9129211e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-3/justification: the 34-gas margin is a bisect measurement (eth_call at block 26,412,348 from
    the relayer, same calldata: 256,914 passes, 256,913 reverts) that no check kind re-runs, and the receipt''s
    245,834 is after a 4,800 refund, so limit minus gasUsed (11,114) is not the margin; record the bisect in the
    Reviewer notes and keep the card a candidate.; what-2/evidence-3: name the wallet module''s own recovery (0x424ea25f)
    beside the signer contract''s (0x71639470); both recovered accounts a (the card was edited after this answer)'
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: author a-9129211e + refuter r-9129211e agree: 34 gas of limit headroom, the change adds at least
    200 warm, bisect recorded in the notes'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the transaction goes to this router, a hand bisect gives 256,914 as the least gas limit against the 256,948 sent, and both recovered accounts have no code, so the change adds at least 200 to a path with 34 spare and a higher limit fixes it."
  claims: "63e7211d5d7d45a9194c309077722cf3ca79fa170bfa43ff36054115ead6267c"
related: []
---

## What happens

This contract deploys a wallet and runs its first signed transaction for the relayer. The wallet's signature check recovers a key with ecrecover in the signer contract it calls. At the relayer's limit it has 34 gas to spare, less than the 200 the change adds warm, so it runs out of gas.

## Evidence

- [deployAndExecute](https://etherscan.io/address/0x9129211efecaf4a1cd76104f5a4082220a783078#code) deploys the wallet through a factory, then calls its execute with all remaining gas.
- [The transaction](https://etherscan.io/tx/0xea8d49317855f5afc66a977c0d69c5a56c4cf9bd387199c5d36723aef21c0e95) sent here in block 26,412,349 with a 256,948 limit succeeds today; the call needs 256,914.
- [ImmutableSigner](https://etherscan.io/address/0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61#code) recovers its key with ecrecover and accepts only the stored one, an account without code.

## Reviewer notes

### Mechanism

The relayer 0xa45a81ea, an account without code, holds EXECUTOR_ROLE and calls deployAndExecute (MultiCallDeploy.sol 55-71) with the counterfactual wallet 0x58c20fe4, its salt, the factory and the user's signed bundle. The wallet has no code yet, so this contract deploys it through the factory (line 65), requires the address to match (line 66) and calls the wallet's execute with the bundle (line 67), a plain call that hands the wallet all remaining gas: this contract fixes no gas amount. The wallet's module is 0xc2d54e4d and its image hash, the salt 0x3bfcfd23, is a 2-of-2 image of 0x424ea25f and the signer contract 0xcff469e5; decoding the signature with the module's rules reproduces that image hash (the bundle's subDigest is the data of the wallet's TxExecuted log in the receipt), so the path recovers 0x424ea25f in the module and 0x71639470 inside ImmutableSigner, which compares it with primarySigner (ImmutableSigner.sol 102) after ecrecover (SignatureValidator.sol 76). Both recovered accounts have no code at the block, so the change still recovers them and only raises the price: 200 gas warm, 3,100 cold. The exact calldata needs 256,914 gas at block 26,412,348 (256,913 reverts with empty data), 34 below the 256,948 the transaction carried; its receipt's 245,834 is what remains once the refunds are paid back, and the limit must cover the gas before them. A hand bisect at block 26,412,348 gives 256,914 as the least limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code (fixed-gas-recovery): the wallet call is a plain external call (line 67) and the recovery is a plain ecrecover, so the sender's limit decides.
- Ruled out: Another contract's transaction: 0xea8d4931 is sent to this address with selector 0x92b2e91b, deployAndExecute, and the bundle it carries is the wallet's own.
- Ruled out: The signer contract's own row: the transaction does not go to 0xcff469e5; this contract reaches it three calls down, so the sender's gas limit belongs to this contract's row.
- Ruled out: A recovered account with real code: both recovered accounts have no code at the block, so the change still recovers them and only the price moves.
- Ruled out: A replay: the study's record holds no run of 0xea8d4931, so the failure rests on the measured least limit and the EIP's price, not on a fork run.
- Ruled out: A second signature check in the bundle: the bundle's one transaction is a USDT transfer from the wallet, which checks no signature.

### Questions

- The row's dossier lists no replay of 0xea8d4931..., and the study's record has no eip8151_more_gas run of it: does it fail under EIP-8151 at its 256,948 gas limit, and with how much more gas does it pass? The failure rests on the measured least limit and the EIP's price, not on a fork execution.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
