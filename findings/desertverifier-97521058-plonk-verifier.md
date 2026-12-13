---
id: desertverifier-97521058-plonk-verifier
format: 2
title: Lighter DesertVerifier accepts BN254 PLONK proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged exit proofs could drain the rollup in desert mode; Lighter can replace it via a gatekeeper-run
  upgrade.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x975210588389526a3a1def1628e7a4d7abdfd121'
  name: DesertVerifier
  project: lighter
  code: verified
  code_url: https://etherscan.io/address/0x975210588389526a3a1def1628e7a4d7abdfd121#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 488023977
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Replace this pairing-based verifier with a hash-based (STARK/FRI) verifier through a ZkLighter upgrade.
evidence_level: source
checks:
- id: c1
  source: '0x975210588389526a3a1def1628e7a4d7abdfd121'
  file: contracts/DesertVerifier.sol
  line: 904
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: check_pairing_kzg calls the BN254 pairing precompile 0x08 to decide the proof.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x975210588389526a3a1def1628e7a4d7abdfd121'
  file: contracts/DesertVerifier.sol
  line: 860
  has: let check_staticcall := staticcall(gas(), 7, folded_evals_commit, 0x60, folded_evals_commit, 0x40)
  says: KZG folding uses the BN254 scalar-multiplication precompile 0x07.
  for:
  - evidence-2
  - what
- id: c4
  source: '0x975210588389526a3a1def1628e7a4d7abdfd121'
  file: contracts/DesertVerifier.sol
  line: 1269
  has: let l_success := staticcall(gas(), 7, mPtr, 0x60, mPtr, 0x40)
  says: point_acc_mul_calldata multiplies proof points on BN254 via precompile 0x07.
  for:
  - evidence-2
- id: escrow-slot5
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 5
  is: '0x975210588389526a3a1def1628e7a4d7abdfd121'
  says: ZkLighter stores this verifier as its desert (exit-hatch) verifier, in slot 5.
  for:
  - notes
- id: escrow-eth-1
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '11247831009790000000000'
  says: ETH held by ZkLighter, in wei, at this card's block.
  for:
  - notes
  - whose
- id: escrow-balance-1-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '59000'
  says: USDT held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '462981236225150'
  says: USDC held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '230951236830000000000'
  says: weETH held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '15476980555990000000000'
  says: LINK held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '25391903515770000000000'
  says: UNI held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '671144062460000000000'
  says: AAVE held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '965390559855290000000000'
  says: SKY held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '123316537914500000000000'
  says: LDO held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-balance-1-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '1042199110'
  says: XAUt held by ZkLighter, in raw token units.
  for:
  - notes
- id: escrow-symbol-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: symbol()(string)
  is: weETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: symbol()(string)
  is: LINK
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: symbol()(string)
  is: UNI
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: symbol()(string)
  is: AAVE
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: symbol()(string)
  is: SKY
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: symbol()(string)
  is: LDO
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: symbol()(string)
  is: XAUt
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-feed-1-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-1-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-1-round
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897254'
  - '180456000258'
  - '1794966675'
  - '1794966695'
  - '129127208515966897254'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-2-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: USDT / USD
  says: Chainlink price pair for the USDT / USD conversion.
  for:
  - notes
- id: escrow-feed-2-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-2-round
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206529'
  - '99900870'
  - '1794927229'
  - '1794927251'
  - '73786976294838206529'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-3-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-3-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-3-round
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206532'
  - '99974673'
  - '1794952559'
  - '1794952571'
  - '73786976294838206532'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-4-pair
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: description()(string)
  is: weETH / ETH
  says: Chainlink price pair for the weETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-4-decimals
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-4-round
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104128'
  - '1107647129184816600'
  - '1794890769'
  - '1794890783'
  - '36893488147419104128'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-5-pair
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: description()(string)
  is: LINK / USD
  says: Chainlink price pair for the LINK / USD conversion.
  for:
  - notes
- id: escrow-feed-5-decimals
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-5-round
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897076'
  - '917130000'
  - '1794966495'
  - '1794966515'
  - '129127208515966897076'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-6-pair
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: description()(string)
  is: UNI / USD
  says: Chainlink price pair for the UNI / USD conversion.
  for:
  - notes
- id: escrow-feed-6-decimals
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-6-round
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966889170'
  - '520570000'
  - '1794967223'
  - '1794967235'
  - '129127208515966889170'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-7-pair
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: description()(string)
  is: AAVE / USD
  says: Chainlink price pair for the AAVE / USD conversion.
  for:
  - notes
- id: escrow-feed-7-decimals
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-7-round
  call: '0x547a514d5e3769680ce22b2361c10ea13619e8a9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '92233720368547785032'
  - '11110476349'
  - '1794966282'
  - '1794966299'
  - '92233720368547785032'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-8-pair
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: description()(string)
  is: SKY / USD
  says: Chainlink price pair for the SKY / USD conversion.
  for:
  - notes
- id: escrow-feed-8-decimals
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-8-round
  call: '0xee10fe5e7aa92dd7b136597449c3d5813cfc5f18'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709554777'
  - '5312439'
  - '1794924159'
  - '1794924179'
  - '18446744073709554777'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-9-pair
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: description()(string)
  is: LDO / ETH
  says: Chainlink price pair for the LDO / ETH conversion.
  for:
  - notes
- id: escrow-feed-9-decimals
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-9-round
  call: '0x4e844125952d32acdf339be976c98e22f6f318db'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419106186'
  - '153088236831253'
  - '1794958880'
  - '1794958895'
  - '36893488147419106186'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
- id: escrow-feed-10-pair
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: description()(string)
  is: XAU / USD
  says: Chainlink price pair for the XAU / USD conversion.
  for:
  - notes
- id: escrow-feed-10-decimals
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-10-round
  call: '0x214ed9da11d2fbe465a6fc601a91e62ebec1a0d6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '92233720368547768984'
  - '380631500000'
  - '1794969049'
  - '1794969071'
  - '92233720368547768984'
  says: Chainlink round used by new_finding.Value.
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review11 (Claude), finding review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-slot5: ZkLighter slot 5 is this verifier; repo valuer at the block gives ZkLighter's holdings 488,023,977 USD, matching value.usd"
  claims: "afe35e7251efdc17ea459d9359c1c67d0fbde5cd71c2d4ce115bda24994f6f93"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: ETH held by ZkLighter, in wei, at this card's block., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "e0cd642f43c84d866681269f289ffaaf95d8791b6029d8849a419ac27d0494d1"
related: []
---

## What happens

DesertVerifier is a gnark PLONK verifier on BN254 whose proof check ends in a pairing call to precompile 0x08. With the setup trapdoor, a quantum attacker can build a proof that this check accepts for a false statement.

## Evidence

- [check_pairing_kzg](https://etherscan.io/address/0x975210588389526a3a1def1628e7a4d7abdfd121#code) accepts a proof on the result of a BN254 pairing staticcall to precompile 8.
- [batch_verify_multi_points](https://etherscan.io/address/0x975210588389526a3a1def1628e7a4d7abdfd121#code) folds KZG openings with BN254 scalar multiplication (precompile 7).

## Reviewer notes

### Mechanism

Verify (DesertVerifier.sol line 188, per the finding) runs the gnark PLONK verification. batch_verify_multi_points (lines ~820-895) folds the claimed openings using BN254 EC_MUL/EC_ADD precompiles (line 860; point_acc_mul_calldata line 1269) and assembles the KZG pairing pair with G2 SRS points (lines 884-893). check_pairing_kzg (lines 901-910) does staticcall(gas(), 8, mPtr, 0x180, ...) at line 904 and stores the pairing result as STATE_SUCCESS. Soundness rests on the BN254 SRS trapdoor staying unknown; a quantum attacker who computes it can forge openings that pass. Per kev's finding, ZkLighter stores this verifier in slot 5 and uses it for desert-mode exits, so once desert mode is active, a forged exit proof could claim more than a user's balance from ZkLighter's escrow.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The verifier itself holds no funds.
- Ruled out: The verifier has never been called.
- Escrow: ZkLighter keeps this contract as its desert (exit-hatch) verifier in slot 5; once desert mode is active, a forged exit proof passing this check lets an attacker claim more than their balance from what ZkLighter holds: 11,247.83 ETH, 463M USDC and smaller priced balances, $488,023,977 at the pinned Chainlink prices (other tokens ZkLighter holds are not priced by tools/tokens.json and are not counted); the same holdings the sibling batch-proof verifier card values, not counted twice.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value set to the escrow ZkLighter holds, $488,023,977 (was $0 held): what a forged desert-mode exit proof accepted here could release.
- 2026-12-13: whose: users (task #2283).
