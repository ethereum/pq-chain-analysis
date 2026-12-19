---
id: bridgeminter-ce6e3394-fixed-signer
format: 2
title: Bridge signing keys cannot be replaced; a signer taking real code stops it
status: confirmed
severity: INFORMATIONAL
justification: The two signing keys are fixed for good, so a signer whose account takes real code would stop the
  bridge permanently.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce6e33945a931465f3778483688ec9a6db536330'
  name: BridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0xce6e33945a931465f3778483688ec9a6db536330#code
  copies: 9
  family: 1736fa207032db0ef435f641743baa99
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the approver and notary accounts free of real code; if either must take real code, deploy a replacement
  bridge first.
evidence_level: source
checks:
- id: gate
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  lines:
  - 51
  - 52
  has: 'hashToVerify,approver)); //dev: invalid signature require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));'
  says: the bridge needs one signature recovering to the approver and one to the notary
  for:
  - evidence-1
  - what
- id: compare
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  line: 67
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: the recovered address is compared with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  line: 108
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the precompile, given all the gas the call has
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  line: 55
  has: IMinter(tokenAddress).mint(sender, bridgedAmount);
  says: when both signatures match, it mints the bridged amount to the sender
  for:
  - what
- id: keys
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  lines:
  - 7
  - 8
  has: address private notary; address private approver;
  says: the notary and the approver are stored state of this contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  lines:
  - 23
  - 24
  has: approver = _approver; notary = _notary;
  says: both keys are written once, in the constructor
  for:
  - evidence-2
  - justification
  - what
- id: slot-notary
  storage: '0xce6e33945a931465f3778483688ec9a6db536330'
  slot: 0
  is: '0x00000000000000000000000081c2481bb02b3b4c345a1e7074254b00aa0a35f3'
  says: the notary is the account 0x81c2 at the block
  for:
  - what
- id: slot-approver
  storage: '0xce6e33945a931465f3778483688ec9a6db536330'
  slot: 1
  is: '0x000000000000000000000000ae77eca9ced0cb830f671ee279aef395373a15cc'
  says: the approver is the account 0xae77 at the block
  for:
  - what
- id: notary-eoa
  code: '0x81c2481bb02b3b4c345a1e7074254b00aa0a35f3'
  is: empty
  says: the notary's account holds no code at the block
  for:
  - what
- id: approver-eoa
  code: '0xae77eca9ced0cb830f671ee279aef395373a15cc'
  is: empty
  says: the approver's account holds no code at the block
  for:
  - what
- id: no-update
  selector: '0xce6e33945a931465f3778483688ec9a6db536330'
  fn: updateSigners(address,address)
  absent: true
  says: no function named updateSigners exists in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-signer
  selector: '0xce6e33945a931465f3778483688ec9a6db536330'
  fn: setSigner(address)
  absent: true
  says: no function named setSigner exists in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-notary
  selector: '0xce6e33945a931465f3778483688ec9a6db536330'
  fn: setNotary(address)
  absent: true
  says: no function named setNotary exists in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-approver
  selector: '0xce6e33945a931465f3778483688ec9a6db536330'
  fn: setApprover(address)
  absent: true
  says: no function named setApprover exists in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0xce6e33945a931465f3778483688ec9a6db536330'
  fn: owner()
  absent: true
  says: the contract has no owner function
  for:
  - justification
  - what
- id: slot-token
  storage: '0xce6e33945a931465f3778483688ec9a6db536330'
  slot: 2
  is: '0x000000000000000000000000f7e945fce8f19302aacc7e1418b0a0bdef89327b'
  says: the token address is set and the re-entrancy flag packed beside it is clear
  for:
  - what
- id: token-mint
  source: '0xf7e945fce8f19302aacc7e1418b0a0bdef89327b'
  file: token.sol
  lines:
  - 101
  - 103
  has: function mint(address to, uint256 value) external only(issuer) {
  says: the token mints only for the address it records as its issuer
  for:
  - what
- id: token-issuer
  storage: '0xf7e945fce8f19302aacc7e1418b0a0bdef89327b'
  slot: 2
  is: '0x000000000000000000000008e506194dcc139dcb35eb01715906b15ba1b7b63d'
  says: the token's issuer is 0xe506, with the token's 8 decimals packed beside it
  for:
  - evidence-3
  - what
- id: mint-fails
  call: '0xf7e945fce8f19302aacc7e1418b0a0bdef89327b'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xce6e33945a931465f3778483688ec9a6db536330'
  reverts: true
  says: a mint called from this bridge reverts
  for:
  - evidence-3
  - what
- id: mint-twin
  call: '0xf7e945fce8f19302aacc7e1418b0a0bdef89327b'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xe506194dcc139dcb35eb01715906b15ba1b7b63d'
  is: 0x
  says: the same mint called from the twin deployment succeeds
  for:
  - what
- id: twin-code
  code: '0xe506194dcc139dcb35eb01715906b15ba1b7b63d'
  is: contract
  bytes: 1409
  says: the twin is a contract of the same 1,409 bytes as this address
  for:
  - evidence-3
  - what
- id: twin-same-code
  bytecode: '0xe506194dcc139dcb35eb01715906b15ba1b7b63d'
  has: '0x608060405234801561001057600080fd5b506004361061002b5760003560e01c80639e07f0db14610030575b600080fd5b61004361003e3660046104a0565b610045565b005b600086815260056020526040902054869060ff161561006357600080fd5b600254600160a01b900460ff161561007a57600080fd5b6002805460ff60a01b1916600160a01b179055604080517f3c1316138cd3c347ee70454f6b80926b84604f3f07629dbed9845a8c06cc9ea360208201529081018890526001600160a01b038a1660608201526080810189905260009060a00160405160208183030381529060405280519060200120905061013f86868080601f016020809104026020016040519081016040528093929190818152602001838380828437600092019190915250506001548b92508591506001600160a01b0316610292565b61014857600080fd5b61019484848080601f0160208091040260200160405190810160405280939291908181526020018383808284376000920182905250548c93508692506001600160a01b03169050610292565b61019d57600080fd5b60008881526005602052604090819020805460ff1916600117905560025490517f40c10f190000000000000000000000000000000000000000000000000000000081526001600160a01b038c81166004830152602482018c9052909116906340c10f1990604401600060405180830381600087803b15801561021e57600080fd5b505af1158015610232573d6000803e3d6000fd5b5050604080516001600160a01b038e168152602081018d90527f48b87fc02925b37a6aefac60c14fa9d8e9988d7dfadf262d4bd845872ca40730935001905060405180910390a150506002805460ff60a01b191690555050505050505050565b6004546040517f1901000000000000000000000000000000000000000000000000000000000000602082015260228101919091526042810183905260009081906062016040516020818303038152906040528051906020012090508085146102f957600080fd5b6103038587610323565b6001600160a01b0316836001600160a01b0316149150505b949350505050565b6000806000806103328561034f565b919450925090506103458684848461037e565b9695505050505050565b6000806000835160411461036257600080fd5b5050506020810151604082015160609092015160001a92909190565b60007f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08211156103b05750600061031b565b8360ff16601b141580156103c857508360ff16601c14155b156103d55750600061031b565b6040805160008082526020820180845288905260ff871692820192909252606081018590526080810184905260019060a0016020604051602081039080840390855afa158015610429573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811661044e57600091505061031b565b95945050505050565b60008083601f84011261046957600080fd5b50813567ffffffffffffffff81111561048157600080fd5b60208301915083602082850101111561049957600080fd5b9250929050565b60008060008060008060008060c0898b0312156104bc57600080fd5b88356001600160a01b03811681146104d357600080fd5b9750602089013596506040890135955060608901359450608089013567ffffffffffffffff8082111561050557600080fd5b6105118c838d01610457565b909650945060a08b013591508082111561052a57600080fd5b506105378b828c01610457565b999c989b509699509497939692959450505056fea2646970667358221220cdf67210038ad517c2c46f363f99a1bbe4cef893cd97d87a0370e3770dee4ba464736f6c634300080a0033'
  says: the twin's runtime code contains this address's whole runtime code
  for:
  - evidence-3
  - what
- id: token-owner
  storage: '0xf7e945fce8f19302aacc7e1418b0a0bdef89327b'
  slot: 0
  is: '0x000000000000000000000000e21ec0340f39d1a5238adf6fef6177fbad13c6d1'
  says: the token's owner is 0xe21e at the block
  for:
  - what
- id: token-set-issuer
  source: '0xf7e945fce8f19302aacc7e1418b0a0bdef89327b'
  file: token.sol
  lines:
  - 87
  - 89
  has: function setIssuer(address newIssuer) external only(owner) {
  says: the token's owner can name a new issuer
  for:
  - what
- id: timelock-admin
  call: '0xe21ec0340f39d1a5238adf6fef6177fbad13c6d1'
  fn: admin()(address)
  is: '0x4486f28dfB9E06AB2063B85fB740cbcB07d8C9A7'
  says: the token's owner answers admin(), a timelock with an admin
  for:
  - what
- id: timelock-delay
  call: '0xe21ec0340f39d1a5238adf6fef6177fbad13c6d1'
  fn: delay()(uint256)
  is: 172800
  says: the timelock waits two days before executing a queued call
  for:
  - what
- id: change
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from a recovery once the recovered account has real code
  for:
  - what
- id: setter
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  lines:
  - 23
  - 24
  has: approver = _approver; notary = _notary;
  says: approver and notary are written only in the constructor
  for:
  - notes
- id: open-submit
  source: '0xce6e33945a931465f3778483688ec9a6db536330'
  file: bridge_minter.sol
  lines:
  - 43
  - 44
  has: external checkNonce(nonce){
  says: bridge has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce6e3394, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BridgeMinter (Galvan), verified, family of 9. Moved from sender-gas-limits to fixed-signer (PQ-17):
    the approver (slot 1, 0xae77...) and notary (slot 0, 0x81c2...) are written once in the constructor, both code-free,
    no function replaces them and the contract has no owner, so a signer whose account takes real code stops the
    bridge for good. The gas claim does not hold at this address: the transaction it cites (0xb8317840, block 26,373,318,
    limit 109,756) was sent to 0x8c30f306, another copy of the same code, which got its own row; this code forwards
    all gas to the precompile. Dormant, not closed: the token''s issuer is the twin deployment 0xe506194d and the
    token''s owner is a Compound timelock (2-of-2 Safe, 2-day delay) exposing setIssuer, with supply 1.25e18 under
    maxSupply 5e18. Refuter re-read all of it and agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified BridgeMinter: the approver and notary are constructor-written, code-free and replaced by no function, so a signer taking real code stops minting for good. INFORMATIONAL PQ-17; the row's gas claim belongs to the copy 0x8c30f306 and got its own row; dormant, not closed, because the token's timelock owner can setIssuer."
  claims: "38cfd580145b22208e29dd64adaf3a0e7d120b487af379f992f8ce2e31ba9484"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Keys written only in the constructor (bridge_minter.sol:23-24), bridge open (43-44); dormant as stated: token issuer is 0xe506 and the timelock owner can setIssuer"
  claims: "837120f41c9e0a002fbbe84c9b7ff2f23edf6a952f47bb235dc486ef47e63573"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge takes any caller (open-submit, bridge_minter.sol:43) and only the constructor writes the approver and notary keys: no setters, no owner, no proxy; mint fails today (twin is the issuer) and all 28 node checks re-ran ok at the block."
  claims: "837120f41c9e0a002fbbe84c9b7ff2f23edf6a952f47bb235dc486ef47e63573"
related: []
---

## What happens

The bridge mints when its fixed approver and notary sign; anyone sends the call. It cannot mint today: its token's issuer is another deployment. If the token's owner makes it the issuer, a key account with real code cannot vouch there, as its code does not run in that call, and mints stop for good.

## Evidence

- The bridge needs one signature recovering to the approver and one to the notary before it mints ([bridge_minter.sol](https://etherscan.io/address/0xce6e33945a931465f3778483688ec9a6db536330#code)).
- Both keys are written once in the constructor and no function replaces them ([bridge_minter.sol](https://etherscan.io/address/0xce6e33945a931465f3778483688ec9a6db536330#code)).
- This bridge is not its token's issuer: that is [0xe506](https://etherscan.io/address/0xe506194dcc139dcb35eb01715906b15ba1b7b63d), another deployment of this code, so a mint from here reverts.

## Reviewer notes

### Mechanism

bridge() (bridge_minter.sol lines 43-59) takes a nonce, a message hash and two signatures. checkNonce reads the nonces mapping (slot 5); the re-entrancy flag is packed in slot 2 beside the token address and is clear at the block. It rebuilds the signed hash from the nonce, sender and amount, then checkEncoding (lines 61-68) rebuilds the EIP-712 digest from the domain separator (slot 4) and requires `signer == recoverSigner(...)` twice: against approver (slot 1) and against notary (slot 0). recoverSigner -> tryRecover (lines 97-114) calls ecrecover (line 108) with all gas and returns address(0) for a bad s, a bad v or an empty recovery, so a signer whose account has real code can never match. When both match, nonces[nonce] = true and IMinter(tokenAddress).mint(sender, bridgedAmount) runs (line 55). The token at 0xf7e9 mints only for its issuer (token.sol lines 101-103), and its issuer (slot 2) is 0xe506, another deployment of this same code, so the mint reverts for this address today and bridge() cannot complete. The token's owner (slot 0) is the timelock 0xe21e, whose setIssuer (lines 87-89) is only(owner): the token's owner can make this bridge the issuer. Amended text: bridge takes any caller (open-submit); the key's code never runs there to vouch, and only the constructor (setter) writes the keys.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: a fixed gas amount on the recovery: the ecrecover call forwards all gas and the code has no constant gas operand, so nothing here fails on the new price alone.
- Ruled out: an ERC-1271 path for a signer with code: none; tryRecover returns address(0) and the code compares that with the stored key.
- Ruled out: the re-entrancy guard: slot 2 packs the token address and the bridging flag, which is clear at the block, so the bridge is not stuck there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
