---
id: contract-dfa6edae-signature-rechecked
format: 2
title: Channel users lose newer balances if the hub's account takes real code
status: confirmed
severity: CRITICAL
justification: Hub-signed states are rechecked on exit; no hub setter exists, so users who did nothing lose.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  code: bytecode
  code_url: https://etherscan.io/address/0xdfa6edae2ec0cf1d4a60542422724a48195a5071#code
  copies: 5
  family: 5c6fba46e8a71080eacef5aafd837cf4
value:
  usd: 18038
  whose: mixed
  basis: held
activity: {}
impact: funds-loss
action: Keep the hub's account free of real code (an EIP-7702 delegation keeps working) until every open channel
  is settled on chain.
evidence_level: bytecode
checks:
- id: chwei
  call: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: totalChannelWei()(uint256)
  is: '8164815699566925554'
  says: 8.16 ETH is counted as held in channels
  for:
  - evidence-2
  - what
  - whose
- id: reserve
  call: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: getHubReserveWei()(uint256)
  is: '1831084114753395441'
  says: 1.83 ETH is the hub's own reserve; with the 8.16 ETH in channels it makes up the 10.00 ETH held
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  is: '9995899814320320995'
  says: the contract's ETH balance is 10.00 ETH, above what channels count
  for:
  - evidence-2
- id: chwei-before
  call: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: totalChannelWei()(uint256)
  is: '8555493234846091126'
  at: 26000000
  says: channel ETH was different about 60 days earlier, so the contract has been used
  for:
  - notes
- id: challenge-fn
  selector: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: emptyChannelWithChallenge(address[2],uint256[2],uint256[2],uint256[4],uint256[4],uint256[2],bytes32,uint256,uint256,string,string)
  says: the contract has the challenge function that takes signed states
  for:
  - what
- id: hub
  call: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: hub()(address)
  is: '0x925488C7cD7E5eB3441885c6C1dfdBEa875E08F7'
  says: the hub address at the block
  for:
  - what
- id: hubeoa
  code: '0x925488c7cd7e5eb3441885c6c1dfdbea875e08f7'
  is: empty
  says: the hub's account has no code
  for:
  - action
  - what
- id: hubnonce
  nonce: '0x925488c7cd7e5eb3441885c6c1dfdbea875e08f7'
  is: 3064
  at: 20000000
  says: the hub had sent 3,064 transactions by block 20,000,000
  for:
  - what
- id: hubnonce2
  nonce: '0x925488c7cd7e5eb3441885c6c1dfdbea875e08f7'
  is: 3064
  says: and none since, up to the block
  for:
  - what
- id: hubcmp
  bytecode: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  has: 7394d397e39dcc523c8e7d86f127e81522d94f1f2b9063dca95419906136ee9084908890600401615627565b60206040518083038186803b15801561370657600080fd5b505af415801561371a573d6000803e3d6000fd5b505050506040513d601f19601f8201168201806040525061373e9190810190613e41565b600054600160a060020a0390811691161461376e57
  says: a delegatecall to the library's recoverSigner (selector dca95419) is followed by a compare of its result
    with the stored hub in slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lib-sel
  bytecode: '0x94d397e39dcc523c8e7d86f127e81522d94f1f2b'
  has: 63dca95419
  says: the library has the recoverSigner(bytes32,string) selector
  for:
  - evidence-1
  - justification
  - what
- id: lib-ecrecover
  bytecode: '0x94d397e39dcc523c8e7d86f127e81522d94f1f2b'
  has: 925160019360a0808501949193601f19840193928390039091019190865af1
  says: the library calls address 0x01, the ecrecover precompile
  for:
  - what
- id: hubslot
  storage: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  slot: '0x0'
  is: '0x000000000000000000000000925488c7cd7e5eb3441885c6c1dfdbea875e08f7'
  says: slot 0 holds the hub
  for:
  - justification
- id: nosetter-1
  selector: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: setHub(address)
  absent: true
  says: setHub(address) is not a function of the contract
  for:
  - justification
- id: nosetter-2
  selector: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: changeHub(address)
  absent: true
  says: changeHub(address) is not a function of the contract
  for:
  - justification
- id: nosetter-3
  selector: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: transferOwnership(address)
  absent: true
  says: transferOwnership(address) is not a function of the contract
  for:
  - justification
- id: nosetter-4
  selector: '0xdfa6edae2ec0cf1d4a60542422724a48195a5071'
  fn: upgradeTo(address)
  absent: true
  says: upgradeTo(address) is not a function of the contract
  for:
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hubcmp and lib-sel show the hub-signed state is recovered via ecrecover and compared to stored hub (slot 0); no hub setter (nosetter-1..4); no other card; PQ-15 fits."
  claims: "22ddb2190f332a89562167c0ee1f40fdc4cab7b2fdad123fdbffb6eaa007d401"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: "tools/verify_card.py, another model, from --prepare: Bytecode re-read at 26,438,999: hub() = slot 0 = 0x925488c7 with no code; checkHubSig delegatecalls the library's recoverSigner (dca95419) and compares with slot 0; no hub setter. Channels hold 8.16 ETH of users and hub, plus 1.83 ETH hub reserve: whose mixed."
  claims: "c67a2abb61337c89622c72b311399b276e230714498e3ddabd646dc9fbe34745"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Agree CRITICAL: hub-signed states are rechecked through ecrecover against slot 0; no hub setter or upgrade exists, so users lose newer balances if the hub takes real code."
  claims: "c67a2abb61337c89622c72b311399b276e230714498e3ddabd646dc9fbe34745"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: states must recover to the stored hub (hubcmp, hubslot) with no hub setter (nosetter-1..4); users lose and the library's recovery forwards all gas (lib-ecrecover)"
  claims: "4bcf2cac26a9df32d6054dd077f4ad7a42e9724dfee3f236ec07fc8cb2bcf531"
related: []
---

## What happens

This Connext channel manager requires a state's signer to be its stored hub. The hub's account has no real code and has sent nothing since block 20,000,000. Neither amended rule helps: only the hub's own code could vouch, which the users cannot force, and warming it changes only the price.

## Evidence

- The [contract](https://etherscan.io/address/0xdfa6edae2ec0cf1d4a60542422724a48195a5071#code) delegates to its library's recoverSigner and requires the result to equal the stored hub.
- At block 26,438,999 the [contract](https://etherscan.io/address/0xdfa6edae2ec0cf1d4a60542422724a48195a5071#code) counts 8.16 ETH as held in channels, below its ETH balance.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode. Slot 0 is hub (storage read equals hub()). In the runtime, a checkHubSig branch (bytes 14019-14164) delegatecalls library 0x94d3..1f2b with selector dca95419 (recoverSigner(bytes32,string)), then compares the result (EQ) with SLOAD of slot 0 and reverts if different; the library calls ecrecover. The runtime has 25 selectors, all named (hub, startExitWithUpdate, emptyChannelWithChallenge, userAuthorizedUpdate, hubAuthorizedUpdate, totalChannelWei, ...) except 0x5f2f3dfd, which loads a channel record. A scan of every SSTORE in the 24,326 bytes finds none with constant slot 0; all write mapping-struct fields or slots 3, 4 and 7, and slot 0 is read only to compare, to pay the hub and in hub(). No selector sets the hub. The scan is my reading, not a check; the card claims only the selector absences.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: the hub already holding real code: it has none at the block.
- Ruled out: the filed Connext card's source: this deployment differs (code hash, library, selector 0x5f2f3dfd), so the card rests on this bytecode; its token (approvedToken is a second asset beside ETH) is not priced here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
