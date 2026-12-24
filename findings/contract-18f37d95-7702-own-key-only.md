---
id: contract-18f37d95-7702-own-key-only
format: 2
title: Wallet account's funds lock if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or add a validator
  first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  code: decompiled
  code_url: code/0x6e19d7a527527fedabe942a834b3cd1f55a8b1c3fd4ff441ab25007987215b96.sol
  copies: 10
  family: '0x5ca1c317a113cb8b17a2e4e2e5c22bdeafb02ca4995a8148cf75716df3178277'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Keep the EIP-7702 delegation, or register a non-ECDSA validator with setValidatorStatus, before taking real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  is: delegation
  target: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  says: the account's code is an EIP-7702 delegation to the logic at 0x5752...2192
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  is: 14
  says: 'the account has sent 14 transactions: it is an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  is: '85301647624206'
  says: the account holds 0.000085 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  is: '16891'
  says: the account holds 0.016891 USDC
  for:
  - evidence-3
- id: ecself
  bytecode: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  has: 6001600160a01b0316301491505093925050505
  says: the ECDSA branch masks the recovered address and compares it with ADDRESS, the account itself
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: valcheck
  bytecode: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  has: 6001600160a01b0381166001148015
  says: validateValidator accepts validator address(1) or one marked in the validators mapping
  for:
  - evidence-1
  - what
- id: val1
  call: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  data: '0x4cf6ff040000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: validator address(1), the account's own ECDSA key, is accepted
  for:
  - what
- id: val2
  call: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  data: '0x4cf6ff040000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x11d5c5600000000000000000000000000000000000000000000000000000000000000002'
  says: an unregistered validator is refused with InvalidValidator
  for:
  - what
- id: valcall
  bytecode: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  has: 7f65a8613c00000000000000000000000000000000000000000000000000000000
  says: other validators are asked through validate(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: setval
  selector: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  fn: setValidatorStatus(address,bool)
  says: the logic has setValidatorStatus to register a validator
  for:
  - action
  - justification
  - what
- id: valsel
  bytecode: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  has: 333014610c6d57
  says: setValidatorStatus requires the caller to be the account itself
  for:
  - action
  - what
- id: setvalself
  call: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  data: '0xaca2490b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  is: 0x
  says: the account itself can register a validator at the block
  for:
  - action
- id: selfonly
  call: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  data: '0xaca2490b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x49e27cff'
  says: another caller cannot register a validator
  for:
  - what
- id: execsel
  selector: '0x5752c77b08de5955a7144d31d482bb21fa372192'
  fn: executeWithValidator((address,uint256,bytes)[],address,bytes)
  says: the logic has the signed executeWithValidator the relayer called
  for:
  - evidence-2
- id: tx
  tx: '0xfeee151287f5d6aaed3b164525c225f2f0f6da0e52246c7d208892f3d45ee52f'
  to: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  ok: true
  says: a relayer's call to the account at block 26,151,901 succeeded
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: vstat
  logs: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  topic: '0xbb6b4490fc9cad217d8a40bdd2173384b86ce8730334d4755538867fea3c0afa'
  from: 25659237
  to: 26438999
  count: 0
  says: the account logged no ValidatorStatusUpdated from its delegation to the block
  for:
  - notes
  - what
- id: vadd
  logs: '0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9'
  topic: '0xe366c1c0452ed8eec96861e9e54141ebff23c9ec89fe27b996b45f5ec3884987'
  from: 25659237
  to: 26438999
  count: 0
  says: the account logged no ValidatorAdded from its delegation to the block
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18f37d95, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-20: an EIP-7702 account whose logic accepts its own key or a validator
    it registers itself; it locks only if it takes the logic as real code without another validator. Author and
    refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show the ECDSA branch compares the recovered signer with ADDRESS and other validators are self-registered; delegation, balances and the relayer's executeWithValidator tx hold"
  claims: "f55fc3be0d2336fb9f21821a42ffdf43e4caf8ddd09cd0fcb5b62fde6e928de5"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: no ValidatorStatusUpdated and no ValidatorAdded log from the account since its delegation (block 25,659,237) (vstat, vadd); the own-key compare and the validator gate hold. All 20 checks re-ran ok on the node at block 26,438,999."
  claims: "f60bce98e9a0e99e59f9ac370ed419b8fbbe8363452a88cb2d352d426b01494b"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (18 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "28a24b35552928ae6723189cae6b611384b53953fd16725f4973321942614921"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 10, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "249e4990a46652b96f11c8257ff52697cf67bf2500c482dd5171af110c7ba989"
related: []
---

## What happens

This account runs unverified wallet logic through an EIP-7702 delegation, which keeps working. The logic accepts the account's own ECDSA key, or a validator contract the account adds. As real code its own key stops recovering and it cannot send; it registered no other validator: its funds lock.

## Evidence

- Its [logic](https://etherscan.io/address/0x5752c77b08de5955a7144d31d482bb21fa372192#code) compares the recovered signer with the account itself, or calls a validator the account registered.
- The account's signed execute is in use: a [relayer's call](https://etherscan.io/tx/0xfeee151287f5d6aaed3b164525c225f2f0f6da0e52246c7d208892f3d45ee52f) to it succeeded.
- The [account](https://etherscan.io/address/0x18f37d95ba12a8bf00747eadc9f7bf8de0f9dea9) delegates to this logic and holds 0.000085 ETH and 0.016891 USDC.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 14) whose code is the EIP-7702 indicator to unverified logic 0x5752...2192 (EIP-712 name wallet-core, 1.0.0). executeWithValidator(calls, validator, sig) bumps a nonce via readAndUpdateNonce, which calls validateValidator: the validator must be address(1) or marked true in the validators mapping (slot base ...2b01). The verify routine then, for validator address(1), recovers with OpenZeppelin tryRecover (precompile 0x01, all gas) and requires the result to equal ADDRESS; for any other validator it calls validate(bytes32,bytes) on it and accepts if the call does not revert. isValidSignature (ERC-1271) takes the validator from the first 20 bytes of the signature and follows the same routine. executeFromExecutor runs a session whose signature goes through the same validator check. setValidatorStatus and addValidator (create2-deploys a validator and registers it), executeFromSelf and revokeSession require msg.sender == address(this). getOwner() returns the account itself. As a delegation the account keeps recovering under EIP-8151. As real code its own key would recover nothing, EIP-3607 stops it sending, so self-only functions are reachable only through a registered non-ECDSA validator.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 accounts delegate to this code at block 26,590,000.
- Ruled out: erc1271: the account's own isValidSignature follows the same validator routine; validator address(1) is ECDSA against the account itself, so it adds no path for the account's own key once it has real code.
- Ruled out: direct-path: executeFromSelf, setValidatorStatus and addValidator need msg.sender to be the account (selfonly, setvalself); an account with real code cannot send transactions (EIP-3607).
- Ruled out: breaks-by-itself: tryRecover forwards all gas (ecrec); the dossier lists no failing replay; the relayed call at block 26,151,901 used the account's ECDSA key as a delegation, which EIP-8151 keeps.
- Ruled out: unused-implementation: this is a live account (nonce 14, holds ETH and USDC), not the logic; the logic 0x5752...2192 and the 7 other addresses of its family are their own rows.
- Ruled out: fixed-gas-recovery: the only recovery staticcall uses GAS, not a constant.
- Ruled out: a validator the account registered: no ValidatorStatusUpdated and no ValidatorAdded log from the account since its delegation at block 25,659,237 (vstat, vadd).

### History

- 2026-11-19: reported.
- 2026-12-10: reviewed again; checks re-run.
- 2026-12-18: the account's ValidatorStatusUpdated and ValidatorAdded logs from its delegation (block 25,659,237) to the block are none (vstat, vadd): no validator is registered, so its funds lock.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 8 -> 10 (#3670).
