---
id: rankedauctionmechanic-dfee0ed4-platform-signer
format: 2
title: Highlight's ranked auctions release escrowed bids on one forgeable platform key
status: confirmed
severity: MEDIUM
justification: A forged platform key pays out the pooled bid escrow to a chosen recipient; only an upgrade changes the scheme.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509"
  name: "RankedAuctionMechanic"
  project: highlight
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509#code
  proxy_of: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
value:
  usd: 80
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the mechanic to verify withdrawal, reclaim and mint claims with a post-quantum scheme; another ECDSA key does not help.
evidence_level: executed
checks:
- id: recover
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  line: 693
  has: "address signer = ECDSA.recover(digest, claimSignature);"
  says: every claim's signer is recovered with ECDSA
  for: [what, evidence-1]
- id: check
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  line: 695
  has: "signer == address(0) || !_isPlatformExecutor(signer) || uint48(block.timestamp) > claim.claimExpiryTimestamp"
  says: the signer must be a platform executor and the claim unexpired
  for: [what, evidence-1, justification]
- id: executor-source
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/MechanicMintManagerClientUpgradeable.sol
  line: 75
  has: "return IMechanicMintManagerView(mintManager).isPlatformExecutor(_executor);"
  says: the executor set asked is MintManager's
  for: [what, evidence-2, notes]
- id: mint-manager
  call: "0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509"
  fn: mintManager()(address)
  is: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  says: the mechanic asks Highlight's MintManager
  for: [evidence-2, notes]
- id: executor
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  fn: isPlatformExecutor(address)(bool)
  args: ["0x308c9392223c1e283de54558e99344437ff623d2"]
  is: true
  says: this account is a platform executor at the block
  for: [what, evidence-2, notes]
- id: executor-count
  storage: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  slot: 164
  is: 1
  says: MintManager's executor set holds one account
  for: [what, evidence-2, notes]
- id: executor-key
  code: "0x308c9392223c1e283de54558e99344437ff623d2"
  is: empty
  says: the executor is a key with no code
  for: [what, evidence-2, justification]
- id: executor-signed
  nonce: "0x308c9392223c1e283de54558e99344437ff623d2"
  min: 1
  says: the executor key has sent a transaction, so its public key is on chain
  for: [evidence-2, notes]
- id: withdraw-pays
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  lines: [513, 515]
  has: "_sendEther(claim.cumulativeBidAmount - platformAmount, _vector.paymentRecipient);"
  says: withdrawAuctionEarnings pays the claimed amount to the owner and the vector's payment recipient
  for: [what, evidence-1, justification, whose, notes]
- id: reclaim-pays
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  line: 486
  has: "_sendEther(_bid.bidAmount, payable(_bid.bidder));"
  says: reclaimBid refunds a bidder its own bid
  for: [whose, notes]
- id: withdraw-guards
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  lines: [505, 510]
  has: "uint48(block.timestamp) <= _vector.endTimestamp || _vector.currency != address(0) || _vector.bidFundsClaimed"
  says: the other guards are an ended vector, ETH currency and earnings not yet claimed
  for: [notes]
- id: rebate
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  lines: [633, 635]
  has: "_sendEther(_claim.rebateAmount, payable(_claim.claimer));"
  says: the mint path pays the claimed rebate to the claimer
  for: [notes]
- id: escrow-in
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  line: 379
  has: "bidAmount != msg.value ||"
  says: a bid pays its amount into the mechanic
  for: [what, notes]
- id: vector-recipient
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  lines: [266, 283]
  has: "address paymentRecipient,"
  says: a new vector's payment recipient comes from the data its registrant gives
  for: [what, notes]
- id: register-vector
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  lines: [704, 707]
  has: "Ownable(_mechanicVectorMetadata.contractAddress).owner() == msgSender"
  says: a collection or its owner registers a mechanic vector
  for: [what, notes]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509"]
  is: 57437360006900000
  says: the mechanic holds 0.0574 ETH at the block
  for: [evidence-3, notes]
- id: forged-withdraw
  call: "0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509"
  data: "0x77c1432033333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000cc0ef9800c292000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000413e9d7cbd418b46d714a6b72a4e92d58ff35e4fa96c094af1c77a41fbb9842dda78be65f966718490a6ceea60414b7daceb666a897cc7c3cba647de23d7ba125e1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: with a test key trusted by MintManager, its withdrawal claim for the whole balance succeeds
  for: [what, evidence-3, notes]
- id: real-refused
  call: "0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509"
  data: "0x77c1432033333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000cc0ef9800c292000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000413e9d7cbd418b46d714a6b72a4e92d58ff35e4fa96c094af1c77a41fbb9842dda78be65f966718490a6ceea60414b7daceb666a897cc7c3cba647de23d7ba125e1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: with real state the same claim is refused as an invalid signature
  for: [what, evidence-3, notes]
- id: upgrade
  source: "0x337c24425e4f748965cc76cbfc707e1936b297cf"
  file: contracts/mint/mechanics/RankedAuctionMechanic.sol
  line: 606
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: the owner can upgrade the implementation
  for: [justification, action, notes]
- id: set-executor
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  line: 581
  has: "function addOrDeprecatePlatformExecutor(address _executor) external onlyOwner {"
  says: MintManager's owner changes which executor addresses are trusted, still checked with ECDSA
  for: [justification, action, notes]
- id: owner
  call: "0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509"
  fn: owner()(address)
  is: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  says: the owner is the Highlight Safe
  for: [justification, action, notes]
- id: owner-threshold
  call: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for: [notes]
- id: team
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/protocol-addresses.json#L24"
  says: Highlight's repository lists this address as its Ethereum RankedAuctionMechanic
  for: [project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims recovered with ECDSA and checked against MintManager's one-key executor set; 42 vectors on 13 collections; 0.0574 ETH pool of bidders' bids owed to bidders or creators with 5% to the owner, whose mixed; owner Safe threshold 2 can upgrade."
  claims: "3a962bac698cec25ea0e61b56ec9fb4dd8f14366782d9ff25318c8d01ee23cde"
related:
- rankedauctionmechanic-dfee0ed4-rotate-signer-before-migrating
---
## What happens

Highlight's ranked-auction mechanic pools all auctions' bids. Paying earnings, reclaiming a bid and mint rebates each need a claim signed by the platform's one executor key, checked with ECDSA; the claim sets the amount. A quantum attacker with the key pays the pool to a recipient it picks.

## Evidence

- [withdrawAuctionEarnings](https://etherscan.io/address/0x337c24425e4f748965cc76cbfc707e1936b297cf#code) recovers the claim signer with ECDSA (lines 693-695) and pays the claimed amount to the vector's payment recipient (line 515).
- The signer must be an executor of [MintManager](https://etherscan.io/address/0x1bf979282181f2b7a640d17ab5d2e25125f2de5e), whose set holds one key with no code that has sent a transaction.
- With a test key trusted, a withdrawal claim it signed pays out all 0.0574 ETH the [mechanic](https://etherscan.io/address/0xdfee0ed4a217f37b3fa87624ee00fe5685bdc509) holds; real state refuses it.

## Reviewer notes

### Mechanism

Bids pay their amount into the mechanic (line 379), one pool for all vectors. _validateClaim recovers the EIP-712 signer (line 693) and asks MintManager.isPlatformExecutor (line 695; MechanicMintManagerClientUpgradeable line 75). withdrawAuctionEarnings (line 501) then pays the signer-chosen cumulativeBidAmount, 5% to the owner and the rest to the vector's payment recipient (lines 513-515), guarded by an ended vector, ETH currency and not yet claimed (lines 505-510); the amount is not tied to that vector's bids. A collection or its owner registers vectors (MintManager lines 704-707) and names the recipient (lines 266-283). The mint path pays a signer-chosen rebate (lines 633-635); reclaimBid refunds the claimer its own bid (reclaim-pays, line 486). MintManager's executor set holds one key with no code that has sent a transaction.

The mechanic holds 0.0574373600069 ETH at the block (held), one pool for the 42 vectors registered on 13 collections (MechanicVectorRegistered in the explorer's log index). The bids stored on chain still total 43.2 ETH because withdrawAuctionEarnings does not delete them, so how much of the balance is losing bids bidders can reclaim and how much is earnings owed to creators is not recorded on chain; all of it came from bidders and is owed to bidders or creators, with the owner's 5% share of earnings: mixed. The mechanic's owner, a Safe with threshold 2, can upgrade it (line 606): a fix by upgrade, MEDIUM.

### Checks

- Signed-path test at the block: MintManager's executor index slot for a test key set to 1; withdrawAuctionEarnings with a claim signed by the test key, an unregistered vector id and cumulativeBidAmount equal to the mechanic's whole balance succeeds; with real state it reverts InvalidSignature. The path is live at the block: nothing else stopped the call.
- Vectors and bids read at the block for the 42 vectors named by the explorer's log index of MechanicVectorRegistered (on 13 collections): 4 live with no bid, 38 ended, 23 of the ended marked bidFundsClaimed; the bids stored total 43.2 ETH, and the 15 ended vectors not marked claimed store 0.017 ETH of bids (7 nonzero bids from one account). Balance read through Multicall3 getEthBalance; owner and Safe threshold read through calls; the deployment list in Highlight's repository names this address.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.
- 2026-12-17: confirmed for #3273 (DeepSeek): whose mixed (the pool is bidders' bids, reclaimable by bidders and owed to creators, with the owner's 5% share); 42 vectors on 13 collections.
