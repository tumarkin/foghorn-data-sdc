module Foghorn.Data.Sdc.Acquisition.US where

import Foghorn.Base
import Prelude


data AcquisitionUsV (i :: EconIndices) (a :: EconType) where

    -- | Deal number identifier: Unique nine digit number assigned to every
    -- individual transaction. (MASTER_DEAL_NO)
    DealNumber :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'DealNumber_

    -- | Acquiror Street Address: Street address of acquiring company at time of
    -- transaction. (A:STREET/ASTR)
    AcqAddress :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Acquiror Financial Advisor(s): Financial advisor to the acquiror's
    -- company, management, or board of directors on the transaction, excluding
    -- law firms. Note: If a firm acts as an Equity Participant (EP), arranges
    -- financing (AF), and/or provides financing (PF), it is not considered
    -- an advisor. Equity participants will always be included in INV. Any
    -- investment bank, commercial bank, or venture capital firm listed as
    -- receiving a fee, is considered an advisor. (AA)
    AcqAdvisors :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Acquiror Nation: Nation of the acquiring company. (ANATION)
    AcqCountry :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Acquiror CUSIP: A 6-character, unique identifier for each company.
    -- Every U.S. company with publicly traded securities is listed in the
    -- Standard & Poors CUSIP directory. If a CUSIP has not been assigned TF
    -- will estimate one according to the rules specified by Standard & Poors.
    -- (ACUSIP)
    AcqCusip :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'AcqCusip6_

    -- | Acquirer primary high tech code: Boolean equal to one if the acquirer is
    -- in a high tech industry (Internal: True if AcqHighTechCodePrimary != 0)
    AcqHighTech :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Acquiror Primary High Tech Code: A three character code for
    -- the acquiror’s primary line of business in the high tech
    -- industry.(AHITECHP)
    AcqHighTechCodePrimary :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Int_

    -- | Acquiror Market Value: Calculated by multiplying the total number of
    -- acquiror shares outstanding times the acquiror’s stock price 4 weeks prior to
    -- announcement date ($mil) (AMV)
    AcqMarketValue4WkBeforeAnnouncement :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Full Acquiror Company Name (1 line): Acquiring company's full name on 1
    -- line, up to 75 characters. See also: ANF [Full Acquiror Company Name (3
    -- Lines)] and AN (Acquiror Name Short). (ANF)
    AcqName :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Acquiror Ultimate Parent Name: Name of the acquiror’s ultimate parent. (AUPNAMES)
    AcqParentName :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Acquiror private: Boolean if the target is a private firm
    -- (Internal: AcqPublicPrivate = 'Priv.')
    AcqPrivate :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Acquiror public: Boolean if the acquirer is a public firm (Internal:
    -- AcqPublicPrivate = 'Public')
    AcqPublic :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Acquiror Public Status: Public status of acquiring company: public,
    -- private, subsidiary, joint venture, government owned. (APUBLIC)
    AcqPublicPrivate :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Acquiror Primary SIC Code: SIC code for acquiror's primary line of
    -- business. (ASICP)
    AcqSicPrimary :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Sic4_

    -- | Acquiror State: State in which the acquiring company is located.
    -- (ASTATE/AcquirorState)
    AcqState :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Acquirer subsidiary: A boolean if the target is a subsidiary (Internal:
    -- AcqPublicPrivate = 'Sub.')
    AcqSubsidiary :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Acquiror Ultimate Parent Primary SIC Codes: Primary SIC codes of the
    -- acquiring company's ultimate parent. (AUPSICP)
    AcqUltimateParentSic :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Sic4_

    -- | Acquiror Ultimate Parent Name: Name of the acquiror’s ultimate parent. (AUPNAMES)
    AcqUltParentName :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Date Announced: The date one or more parties involved in the
    -- transaction makes the first public disclosure of common or unilateral
    -- intent to pursue the transaction (no formal agreement is required).
    -- Among other things, Date Announced is determined by the disclosure
    -- of discussions between parties, disclosure of a unilateral approach
    -- made by a potential bidder, and the disclosure of a signed Memorandum
    -- of Understanding (MOU) or other agreement. For transactions prior to
    -- 2006 this date is set to equal Rank Date. Date Announced must be dated
    -- either on or before the Rank Date. Therefore, in cases where the first
    -- public announcement of a transaction is made after the transaction
    -- has completed, Date Announced should equal both Rank Date and Date
    -- Effective/Unconditional. (DATEANN)
    AnnouncementDate :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'AnnouncementDate_

    -- | Competing Bidder Flag: Yes/No flag set to 'Y' where a third party
    -- launched an offer for the target while this original bid was pending.
    -- Challenging bids are covered under a separate record and deal number
    -- with challenger as Acquiror. SEE CHA. (COMPETE)
    CompetingOffer :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Acquiror Termination Fee Flag. A Yes/No flag set to 'Y' when the
    -- acquiror (Y/N) is liable to pay a termination fee to the target. (ATERM)
    DealAcqTerminationFee :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Acquiror Termination Fee ($ Mil): Fee acquiror pays to target if the deal is
    -- not completed. (ATERMFEE)
    DealAcqTerminationFeeAmount :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Deal attitude: Attitude of the Transaction: Attitude or recommendation of
    -- the target company's management or board of directors toward the transaction;
    -- e.g., Hostile. SEE ATTC. (ATTITUDE)
    DealAttitude :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Deal attitude friendly: Boolean if the deal is friendly (Internal:
    -- DealAttitude = 'Friendly')
    DealAttitudeFriendly :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Deal attitude hostile: Boolean if the deal is hostile (Internal:
    -- DealAttitude = 'Hostile')
    DealAttitudeHostile :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Tender Offer Flag: Yes/No flag set to 'Y' when a tender offer is
    -- launched for the target. A tender offer is a formal offer of determined
    -- duration to acquire a public company's shares made to equity holders. The
    -- offer is often conditioned upon certain requirements such as a minimum
    -- number of shares being tendered. (TENDER)
    DealAttitudeTenderOffer :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Deal attitude unsolicited: Boolean if the deal is unsolicited
    -- (Internal: DealAttitude = 'Unsolic.')
    DealAttitudeUnsolicited :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Bankruptcy Flag: Yes/No flag set to 'Y' when the target company is
    -- bankrupt or goes bankrupt during the transaction. (BANKRUPT)
    DealBankruptcyAcquisition :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Form of the Transaction: 10 codes describing the specific form of
    -- the transaction:
    --
    -- M (MERGER): A combination of business takes place or 100% of the stock
    -- of a public or private company is acquired.
    --
    -- A (ACQUISITION): deal in which 100% of a company is spun off or split off
    -- is classified as an acquisition by shareholders.
    --
    -- AM (ACQ OF MAJORITY INTEREST): the acquiror must have held less than 50%
    -- and be seeking to acquire 50% or more, but less than 100% of the target
    -- company’s stock.
    --
    -- AP (ACQ OF PARTIAL INTEREST): deals in which the acquiror holds less than
    -- 50% and is seeking to acquire less than 50%, or the acquiror holds over
    -- 50% and is seeking less than 100% of the target company’s stock.
    --
    -- AR (ACQ OF REMAINING INTEREST): deals in which the acquiror holds over
    -- 50% and is seeking to acquire 100% of the target company’s stock.
    --
    -- AA (ACQ OF ASSETS): deals in which the assets of a company, subsidiary,
    -- division, or branch are acquired. This code is used in all transactions
    -- when a company is being acquired and the consideration sought is not
    -- given.
    --
    -- AC: (ACQ OF CERTAIN ASSETS): deals in which sources state that “certain
    -- assets” of a company, subsidiary, or division are acquired.
    --
    -- R (RECAPITALIZATION): deals in which a company undergoes a
    -- shareholders’ Leveraged recapitalization in which the company issues
    -- a special one-time dividend (in the form of cash, debt securities,
    -- preferred stock, or assets) allowing shareholders to retain an equity
    -- interest in the company.
    --
    -- B (BUYBACK): deals in which the company buys back its equity securities
    -- or securities convertible into equity, either on the open market, through
    -- privately negotiated transactions, or through a tender offer. Board
    -- authorized repurchases are included. EO (EXCHANGE OFFER): deals in which
    -- a company offers to exchange new securities for its equity securities
    -- outstanding or its securities convertible into equity.
    --
    -- (FORM)
    DealForm :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Going Private Flag: 'Y' indicates that a private acquiror or a
    -- financial sponsor is acquiring a public target and upon completion,
    -- the target will no longer have any of its shares traded on the public
    -- market. In cases where an investor group is acquiring a public target,
    -- the Going Private Flag will be set to Y when there is buyside financial
    -- sponsor activity. The Going Private Flag will also be set to 'Y' even if
    -- the public target, one that is originally intended to be taken private,
    -- remains a public entity upon deal completion. (GPRIVATE)
    DealGoingPrivate :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Leveraged Buyout Flag: Retrieves leveraged buyout transactions. Thomson
    -- Reuters includes transactions in which management forms a part of the
    -- investor group in this definition, as well as transactions that are
    -- identified as an LBO in the financial press if a majority interest of the
    -- target company is acquired(LBO)
    DealLeveragedBuyout :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Liquidation Flag: Yes/No flag set to 'Y' where transaction was part of
    -- a liquidation plan. (LIQ)
    DealLiquidation :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | LLitigation Flag: Yes/No flag set to 'Y' where the players launched
    -- litigation as a result of the transaction. (LIT/LITIGATION)
    DealLitigation :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Merger of Equals: Target and acquiror are considering
    -- their merger a Merger of Equals. Merger of Equals indicates that the target
    -- and acquiror in a stock swap transaction have approximately the same market
    -- capitalization, and the ownership of the new entity will be owned roughly 50/50
    -- by the target and acquiror shareholders. Both companies should also have close
    -- to equal representation on the board of the new company. In almost all Merger
    -- of Equal’s deals the articles will specifically state that it is a Merger of
    -- Equals. (MOE)
    DealMergerOfEquals :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Number of Bidders: The number of entities (including the acquiror)
    -- bidding for a target. Also, the number of challenging deals for one
    -- target. For deals with only one bidder (ie. no challenger), Number of
    -- Bidders will be 1. Deals for the other bidders can be seen by reporting
    -- on the Related M&A Deal set of data items. (BIDCOUNT)
    DealNumberBidders :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Int_

    -- | Initial Price per Share: Initial price per common shares or partnership
    -- units offered by the acquiror in the transaction. The initial price per
    -- share is only applicable in transactions where the terms are amended.
    -- (PR_INITIAL)
    DealOfferPricePerShareInitial :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Privatization Flag: ‘Y’ indicates a government or government
    -- controlled entity sells shares or assets to a non-government entity.
    -- Privatizations include both direct and indirect sales of up to a 100%
    -- stake to an identifiable buyer and floatations of stock on a stock
    -- exchange. The former is considered an M&A transaction and will be
    -- included in the quarterly rankings; the latter will not. (PRIVATIZATION)
    DealPrivatization :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Restructuring Flag: Yes/No flag set to 'Y' when the transaction is
    -- part of, or the target is undergoing, a restructuring whereby the debt
    -- on the balance sheet is reduced through a bankruptcy/distressed sale, a
    -- tender offer or exchange offer for existing debt securities, or a loan
    -- modification. A transaction is defined as a restructuring only if one
    -- or more of the following conditions have been met: (i) the company has
    -- publicly confirmed that it has retained a restructuring advisor, has
    -- filed for bankruptcy/receivership protection, has publicly confirmed
    -- plans to restructure its debt, or has gone into default or has missed
    -- a coupon payment, (ii) an S&P/Moody issuer, issue, or probability of
    -- default rating of CCC+/Caa1 or below either before or in reaction to the
    -- announcement of the restructuring plan, (iii) a debt-for-debt exchange
    -- offers where debt holders will exchange their bonds at a discount, or
    -- (iv) a credit facility or debt security carries a yield of at least 1,000
    -- bps over US Treasuries.(RESTRUCT)
    DealRestructuring :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Reverse Takeover Flag: ‘Y’ indicates a merger in which the
    -- acquiring company offers more than 50% of its equity as consideration
    -- offered to the target company resulting in the target company becoming
    -- the majority owner of the new company. (REVERSE)
    DealReverseTakeover :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Self-Tender Flag: ‘Y’ indicates when a company offers to buy back
    -- its equity securities or securities convertible into equity through a
    -- tender offer. A company essentially launches a tender offer on itself to
    -- buy back shares. (STENDER)
    DealSelfTender :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Spinoff Flag: ‘Y’ indicates a 'spinoff,” which is the tax free
    -- distribution of shares by a company of a unit, subsidiary, division, or
    -- another company's stock, or any portion thereof, to its shareholders. TF
    -- tracks spinoffs of any percentage. (SPIN)
    DealSpinoff :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Status of the Transaction: Most recent status of the transaction.
    -- Status codes are grouped into 5 categories: Completed, Pending,
    -- Tentative, Unknown, and Withdrawn. When selected, these 5 categories
    -- are expandable and correspond to the following status codes listed in
    -- alphabetical order:
    --
    -- C=Completed: the transaction has closed.
    --
    -- I=Intended: the acquiror has announced that they propose or expect to
    -- make an acquisiton, generally used for Repurchases.
    --
    -- L=Pending Due to Regulatory Reasons: (for UK deals only) status during
    -- the period of time in which the transaction is under regulatory review by
    -- the MMC (SEE STATUS_MMC).
    --
    -- NA= Status Unknown: This feature is currently under construction. Status
    -- Unknown will allow the user to select or exclude transactions for which
    -- no definitive, conclusive evidence of the outcome of the deal was
    -- available after extensive research.
    --
    -- P=Pending: the transaction has been announced but has not been completed
    -- or withdrawn.
    --
    -- PC=Partially Completed: (for U.S. tender offers only) the tender offer
    -- has been completed, but the actual merger of the two parties has not yet
    -- taken place (partially completed deals are considered pending for TF
    -- Ranking purposes).
    --
    -- S=Seeking Buyer: the target company has announced plans to seek out a
    -- buyer or buyers for its assets or the company itself.
    --
    -- R=Rumor: reports about a likely transaction have been published in the
    -- media, but no formal announcement has been made by either the target or
    -- acquiror.
    --
    -- DR=Discontinued Rumor: a target company has formally denied the rumor of
    -- an acquisition or merger.
    --
    -- U=Unconditional: (for UK, Australian, and New Zealand deals only) the
    -- initial conditions for the transaction set forth by the acquiror have
    -- been met, but the deal is still not completed (unconditional deals are
    -- considered completed for TF Ranking purposes).
    --
    -- W=Withdrawn: the target or acquiror in the transaction has terminated its
    -- agreement, letter of intent, or plans for the acquisition or merger.
    --
    --
    -- SW=Seeking Buyer Withdrawn: the target in the transaction has terminated
    -- its plans to (STATUS)
    DealStatus :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Poison Pill Flag: Yes/No flag set to 'Y' where the target company
    -- invokes a poison pill or the existence or enactment of a poison pill
    -- discourages the potential acquiror. Poison pill is indicated only if it
    -- affects the transaction. (POISON)
    DealTgtPoisonPill :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target Termination Fee Flag. A Yes/No flag set to 'Y' when the target
    -- is (Y/N) liable for a termination fee, also referred to as a 'breakup'
    -- fee, to the acquiror. (TTERM)
    DealTgtTerminationFee :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target's Termination Fee: The amount of the termination fee the target
    -- will pay. (TTERMFEE)
    DealTgtTerminationFeeAmount :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Value of Transaction ($ mil): Total value of consideration paid by the
    -- acquiror, excluding fees and expenses. The dollar value includes the
    -- amount paid for all common stock, common stock equivalents, preferred
    -- stock, debt, options, assets, warrants, and stake purchases made within
    -- six months of the announcement date of the transaction. Liabilities
    -- assumed are included in the value if they are publicly disclosed.
    -- Preferred stock is only included if it is being acquired as part of a
    -- 100% acquisition. If a portion of the consideration paid by the acquiror
    -- is common stock, the stock is valued using the closing price on the
    -- last full trading day prior to the announcement of the terms of the
    -- stock swap. If the exchange ratio of shares offered changes, the stock
    -- is valued based on its closing price on the last full trading date
    -- prior to the date of the exchange ratio change. For public target 100%
    -- acquisitions, the number of shares at date of announcement (CACT) is
    -- used. (VALUE)
    DealValue :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Effective Date: Date when the entire transaction is completed
    -- and effective. In a two-step transaction this is the date when the
    -- second-step merger is completed. See also DUNCON (Date Unconditional)
    -- when searching targets headquartered in the United Kingdom, Australia,
    -- and New Zealand. (DATEEFF)
    EffectiveDate :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Date_
    
    -- | Percentage of consideration paid in cash: Value paid in cash divided by
    -- total value. PCT_CASH = VALCASH / VAL *100% (PCT_CASH)
    PctPaymentCash :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Percentage of consideration paid in other then cash or stock: Total
    -- value minus value paid in cash and stock divided by total value.
    -- PCT_OTHER = [(VAL - VALCASH - VALCOM) / VAL] *100% (PCT_OTHER)
    PctPaymentOther :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Percentage of consideration paid in stock: Value paid in stock divided
    -- by total value. PCT_STK = VALCOM / VAL *100% (PCT_STK)
    PctPaymentStock :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Percentage of consideration which is unknown.  (PCT_UNKNOWN)
    PctPaymentUnknown :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Percentage of Shares Acquired: Transaction - For public targets: Number
    -- of common shares acquired in the transaction divided by the total number
    -- of shares outstanding. - For private targets or assets: Percentage of
    -- economic ownership acquired in the transaction. (PCTACQ)
    PctSharesAcquired :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Percentage Held at Announcement Date:
    --
    -- - For public targets: Percentage of common, or common equivalent, shares
    -- outstanding held by the acquiror as of the announcement date.
    --
    -- - For private targets or assets: Percentage of economic ownership held by
    -- the acquiror as of the announcement date.
    -- 
    -- (PHDA)
    PctSharesHeldAtAnnouncement :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Percentage of Shares Owned After Transaction: Number of common shares
    -- acquired in the transaction plus any shares previously owned by the
    -- acquiror divided by the total number of shares outstanding. (PCTOWN)
    PctSharesOwnedAfterTransaction :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Percentage of Shares Acquiror is Seeking to Own After Transaction: The
    -- total percentage of common, or common equivalent, shares outstanding that
    -- the acquiror seeks to own after the transaction is completed. This field
    -- is an aggregate of the percentage of the target’s shares already owned
    -- by the acquiror previous to the transaction plus the percentage of the
    -- target’s shares that the acquiror seeks to acquire in the transaction.
    -- (PSOUGHT + PHDA) (PSOUGHTOWN)
    PctSharesSought :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Premium 1 Day Prior to Announcement Date: Premium of offer price to
    -- Premium 1 Day Prior to target closing stock price 1 day prior to the
    -- original announcement date, Announcement expressed as a percentage
    -- ((HOSTPR – HOSTC1DAY) / HOSTC1DAY) * 100 (PMDAY)
    Prem1Day :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Premium 1 Week Prior to Announcement Date: Premium of offer price
    -- to target closing stock price 1 week prior to the original announcement date,
    -- expressed as a percentage ((HOSTPR – HOSTC1WK) / HOSTC1WK) * 100 (PMWK) 
    Prem1Week :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Premium 4 Weeks Prior to Announcement Date: Premium of offer
    -- price to target closing stock price 4 weeks prior to the original announcement
    -- date, expressed as a percentage ((HOSTPR – HOSTC4WK) / HOSTC4WK) * 100. (PM4WK)
    Prem4Week :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Status completed: Boolean if deal is completed. (Internal: True for
    -- Status == "Completed" and False otherwise.)
    StatusCompleted :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target Street Address: Street address of target's primary business or
    -- division at the time of the transaction. (T:STREET)
    TgtAddress :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Target Book Value Per Share: Equals common equity divided by the actual
    -- number of common shares outstanding as of the date of the most current
    -- financial information prior to the announcement of the transaction ($ per
    -- share). (BOOKVALUE)
    TgtBookValuePerShare :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Target Nation: Nation in which target’s primary business or division
    -- was located at the time of the transaction. (TNATION)
    TgtCountry :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Target CUSIP: CUSIP for the target company. The CUSIP is a six
    -- character, unique identifier for every target and acquiror. Every US
    -- company with publicly traded securities is listed in Standard & Poor's
    -- CUSIP Directory. In cases where a CUSIP has not been assigned, TF will
    -- estimate one according to S&P's guidelines for estimating CUSIPs.
    -- (MASTER_CUSIP)
    TgtCusip :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'TgtCusip6_

    -- | Target primary high tech code: Boolean equal to one if the target is
    -- in a high tech industry (Internal: True if TgtHighTechCodePrimary != 0)
    TgtHighTech :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target Primary High Tech Code: A three character code for the
    -- target’s primary line of business in the high tech industry.
    -- (HITECH_PRIM)
    TgtHighTechCodePrimary :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Int_

    -- Defensive Lockup Flag (Y/N) Yes/No flag set to 'Y' where the target
    -- grants the acquiror (or acquiror grants the target) an option to purchase
    -- stock or assets (e.g. a division or subsidiary) in order to make a
    -- competitive bid more expensive or less attractive. LOCKUP is noted on
    -- friendly deals when it is granted. (LOCKUP)
    TgtLockup :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target Lockup Percentage (%):The percentage of the target company's
    -- common stock outstanding that the acquiror was granted an option to
    -- purchase at a set price due to a lockup agreement. See also LOCKUP and
    -- LOCKUPDESC1. (T_LOCKUP_PCT)
    TgtLockupPct :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Target Market Value: Calculated by multiplying the total number of
    -- target shares outstanding times the target stock price 4 weeks prior to
    -- announcement date ($mil). (MV)
    TgtMarketValue4WkBeforeAnnouncement :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Full Target Company Name (1 Line): Full target company name on 1 line;
    -- up to 75 characters. (T:MANAMEL)
    TgtName :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Target non-US: Booleanif target is not US domiciled (Internal: True if
    -- TgtCountry != 'United States')
    TgtNonUs :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target Ultimate Parent Name: Name of the target’s ultimate parent. (TUPNAMES)
    TgtParentName :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Target private: Boolean if the target is a private firm (Internal:
    -- TgtPublicPrivate == 'Priv.')
    TgtPrivate :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target public: Boolean if the target is a public firm (Internal:
    -- TgtPublicPrivate == 'Public')
    TgtPublic :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Target Public Status Long: Form of ownership of the target company at
    -- the time of the transaction. (TPUBLIC)
    TgtPublicPrivate :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Target Shares Outstanding: Number of target common shares outstanding,
    -- excluding treasury shares, from the most recent balance sheet available prior to
    -- the announcement of the transaction. Does not include common share equivalents.
    -- (COMDFIN)
    TgtSharesOutstanding :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Float_

    -- | Primary SIC Code: The SIC code of the target company's primary line of
    -- business. (TSICP)
    TgtSicPrimary :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Sic4_

    -- | Target State: State of target's primary business or division at the
    -- time of the transaction. (TSTATE)
    TgtState :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

    -- | Target subsidiary: Boolean if the target is a subsidiary (Internal:
    -- TgtPublicPrivate = 'Sub.')
    TgtSubsidiary :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Bool_

    -- | Primary SIC Code: The SIC code of the target company's ultimate parent's primary line of
    -- business. (TUPSICP)
    TgtUltimateParentSic :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Sic4_

    -- | Target Ultimate Parent Name: Name of the target’s ultimate parent. (TUPNAMES)
    TgtUltParentName :: AcquisitionUsV ('Panel 'DealNumber_ 'AnnouncementDate_) 'Text_

deriving instance Show (AcquisitionUsV i a)
deriving instance Eq (AcquisitionUsV i a)
deriving instance Ord (AcquisitionUsV i a)

