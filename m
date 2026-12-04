Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411861;
	b=Mqm8nyKZ7G+Kz2YSUEF5x1utZDeOEPGVY6A8FdyTqLVAflblhoIBj8r/ANeSfWNMbuxh
	 dpG34LEV7EzV9ctGkAYMLFlhneKfgDE2shKM4BpZEpgRtD0RJxttS5TOGXdyOecrDo0mg
	 yMJLR/WDzUyuWyH6NzvRJj789Uf3w+3FsYoEhNx0zGUV8R3Khw+UwgU0Kmjlmd4o2nsho
	 5gyadFjGEF3tbPW3sFYrD0yqYYcyYPT5IjGplDN1MhN/l23CK1CFm47/sQ9ubAInfyyqs
	 J5BqBvDEHTz+2tg0C2SfUxj0WYbMCdRCfd2riLVhakVLjVZXNzbzGkKaHFeOAcBR+oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411861;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
	b=vK3JuBI+RP91OiipPCDHSwvHF2CrsjNF5uEbQuCIX/UajLcTAK9s9IW+GfYbxUWmq06v
	 HpJVFglfhDlcixfpGU1J4shY0KTmIt93Er1YOvHrgNeasEKI0PKtgE9d64uHtyWF8kOn6
	 xk85Sf63W3GQWjOIT2esAmClXLzoWl5Ps4NXYpxc3Dl/IlnCdAN85poUJe7iXNW/47pGf
	 M4f3o0auNWOnPEmOZlMfFVhN4nNhlacVcNVgL5Ltr/qnoL8aTzazs/kS1z0/11iGJmyHZ
	 UGEt+B3CCs+IoXeAExZzV4MrbAT1bxmqoPAO70o62VJHoZ1VGfc/NjZhezyZ0RXmwwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=WvyZA89I;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=AJ+Hv2Sy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FA1606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 19:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=WvyZA89I;
	dkim=pass (1024-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=AJ+Hv2Sy
Received: from mail-ej1-f69.google.com ([209.85.218.69])
 	by mxgoog2.mail.janestreet.com with esmtps (TLS1.3:TLS_AES_128_GCM_SHA256:128)
 	(Exim 4.100.3)
 	id 1xZYmq-00000002Hs7-2Vpp
 	for sashiko-reviews@lists.linux.dev;
 	Fri, 04 Dec 2026 14:17:40 -0500
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c504b52eed3so127546466b.1
         for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 11:17:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411859; cv=none;
         d=google.com; s=arc-20260327;
         b=nnbjV+W7LVh7CvKmNYWZ0Ga74SpmN1QfH3trC6xFdEWNTPhr43zlBMbIWX+GcYoWxi
          3kwYUSYJ8MaBvFk7KKp/B9fDNAHpQmnEkQFeyXH31xYIHhwHyjqwK7KVquQ3/yecZuXT
          4eUUUZ2mVoSTrq5N+LvPil38eQ7UIkJwSSWswqQxRTR+DE+uxNoL0ZbE9+x8gCrR3cU1
          cWDtSaQC3nwDAC+bH9zC4fdBVrOvWZDFPqWF39px3dEHh9nQnvwE7z2H4JaWqCepZD+3
          on1+nlFk8v/wHVjrNLlHaxvjXbDcymYYF1eKvd8qHtXn9LVJPFnRd8gz1a3ZzE7qyxuu
          TRqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
         h=cc:to:subject:message-id:date:from:in-reply-to:references
          :mime-version:dkim-signature;
         bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
         fh=zndZNPCVKbbmW8E7yT4NWrtglBEaAwNgHXZBc+/xRQE=;
         b=XIbO1ZoBEQaCi2b958IhmjWzdMCkLCMabOM4AYBEjZ1DLRsiT59Xb1HAfbR2YGSplp
          NwIClZvqqVn4mrto0cLVbllqQfNB2zBIe0SGeht8Wtq7moSd2U/UY/xBE6q/tAGHn8OM
          9rByFgE66YUxFMK2/ufNK8L0BwSmstEryUsCIs0Nh++/7P6uy4fUfHCKmuIDMq0n8Ex6
          aFdooaR0n4ko+jVTBZdoyQzweVbzD0Kz3SKJD71SIMM+ISDPUuV/YrlMf9fIsCPViHMj
          dgj/oB/7ooOeHGbFf90hI4GzwBuhQb2Jc+SbOX/QJ8CXnGGb0g9dabT+rnTuEccfQs2p
          q29A==;
         darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796411860;
  bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
  h=References:In-Reply-To:From:Date:Subject:To:Cc;
  b=WvyZA89ISj7kb2yerFCvDc16jfjMoI88AFpohSo7yBCv6030SucLOCi5opGNBI3Fi
  XvhHMGzQ86B83OXdde1NU5i7w39Yx14Go0ATAnyo5RAEIOmKtjCGay0QBVdLA1DgHA
  zwasVdv4M+wt5YbtFVd+FL2K5r5GV5yQ9btTYJ3kvfz1KaqttoYPXYkP4yhsu317D0
  FChibvakyK70PZaOfeykCHWBqM3KOx4RZQS0gzDcB0FIGm0NernBIfsOo+z2Smb+xE
  WUIsx6Cy8NXRQ2zF82YxUisiyoNF4uZL6jIOnwuiVbDzbTxaU4Kr3vSoB8frZs55xw
  /nnZy8WXfJXVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=janestreet.com; s=google; t=1796411859; x=1797016659; darn=lists.linux.dev;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:from:to:cc:subject:date:message-id:reply-to
          :content-type;
         bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
         b=AJ+Hv2SywI+pDzerKORwCNQz8Tf5nDe3YUYtsPPl04suiP96HK4nWTeRDNcCTLlov/
          h8QPKxowQJkS+PfxDPbExzdqenpzAi+39n5YjgksFQqRbiiEFO/XKBDEQDi2AbIeDhtF
          C9vhDO2spomUR+Z/taCEZkLQQxZsK+PdTscSk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=1e100.net; s=20260707; t=1796411859; x=1797016659;
         h=content-type:cc:to:subject:message-id:date:from:in-reply-to
          :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
          :subject:date:message-id:reply-to:content-type;
         bh=EDUrpi0T1BflLaDYRH9l+8V62U8g6nOKmKnbiqMKZRQ=;
         b=yth/mvIYE66+m+nRO6W5VpMs/dWImn+HG6H4c9P4tIK5WONhskM1S0PvySE+0dPxkX
          xjuig9qmD4HmC57RW0yx3Uy0lS9t2DUEYYQCo+rfrF3hWCBwPtscn2TcDVmrfFAxU4h3
          LnxpseLPZtynv1yXkVmUw886y5sZhcYHh0G832I4eFj+wcaVhjueafcKP/KjBQACGnFz
          VFc9kEBJe7HWRZj7U4beAEl7Cmj3r45RYE29umF/ZujPOeJn2hApS2gFepkLNm9kD6JX
          /hDQd/mj13BvhzqhGkyU6moFX+YZmF4n0vg0DmZRv2UA9mZMzUhru4dlHABgA7udFyKf
          VRmQ==
X-Gm-Message-State: APuU4Z+SOcoNa+VLtC6qLX+YrPH+eUQkeNMIX+PhDqVqc9nCGdTNzMu8
 	aQ0MfAqPdugvvoRpyyIj6/2Jy1CoptpG7mSm+LRFhE9Xvqap97hBCSaEZrKCJHK5CrMBGw01lq1
 	WRtCnioPaOeSsIsIdI8+UgTb4aNM6S3LbOnoFFTL49B3M+fZOV9d4Y4j5NbaMlxEXmUVB/3YkZ8
 	1DY5fk7UH/5ueScy9FUNSyJW3w8QO7r2/ti+rmlnuFAiU3A8ES0fpG7Q==
X-Gm-Gg: AZFdTZfQ6Kttyhruj7lGpPRio+Ee6SQCYYTV5VhDkxsBZANefl9K6ph9MqvTz4XIUoE
 	DEk87oJTsCT6QeROYeKK/BwtBI/taYaVw/X5Q14CJhUH4k65lb6nhQyurLekBdIAr4Q0sSAChRZ
 	vSx7FebpeMXgxDwXKdbAceF36XnmNHqofuu82yvOykh3HHDP9S7CUFkOXf
X-Received: by 2002:a17:907:3f1d:b0:c41:4964:90b6 with SMTP id a640c23a62f3a-c5262542ce8mr229593666b.36.1796411859751;
         Fri, 04 Dec 2026 11:17:39 -0800 (PST)
X-Received: by 2002:a17:907:3f1d:b0:c41:4964:90b6 with SMTP id
  a640c23a62f3a-c5262542ce8mr229592566b.36.1796411859376; Fri, 04 Dec 2026
  11:17:39 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130193139.1401044-1-ehagberg@janestreet.com>
  <20261204174621.3475573-1-ehagberg@janestreet.com> <20261204174621.3475573-3-ehagberg@janestreet.com>
  <sashiko-outbox-250398@kernel.org>
In-Reply-To: <sashiko-outbox-250398@kernel.org>
From: Eric Hagberg <ehagberg@janestreet.com>
Date: Fri, 4 Dec 2026 14:17:28 -0500
X-Gm-Features: Aa3M54ps2AfZEkMsHSddXCBokZseOd16W42DdDQWYYAApoqsyOuQgAzycNg-ePE
Message-ID: <CAAH4uRA8SDHyXKmF3mPv99saOmS1M6c6E2LJJFk607dq6LiKjw@mail.gmail.com>
Subject: Re: [PATCH RESEND 2/3] md/raid10: re-arm in-progress bitmap chunks
  when recovery is interrupted
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io, 
 	Jason Chu <jaschu@janestreet.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 04, 2026, sashiko-bot wrote:
> [Severity: Medium]
> Can calling raid10_abort_sync_bitmap(mddev, 0) and skipping close_sync()
> permanently leave NEEDED_MASK set on already-recovered chunks?

Yes. After an aborted recovery, a chunk whose copies on the recovering
member all lie below the checkpoint gets NEEDED back, and the resumed
recovery, which starts at the recovery offset, does not visit it again.
The chunk then stays dirty until a later resync, check or repair syncs
it. No data is lost, but the bit and its counter page stay in use, and
those chunks are copied again after a later unclean shutdown or re-add.
The commit message ("copied again later") should say that.

A lower bound derived from curr_resync and the layout would leave most
of those chunks clean. We kept the walk from sector 0 because it is
simple and cannot skip a copy. If you prefer the tighter bound, or the
md-bitmap.c approach from question 1 in the cover letter, we will do
that in v2.

> [Severity: Low]
> Is this rationale (and the matching note in the commit message) accurate
> for aborted recovery?

No, it is imprecise. For an aborted recovery llbitmap_end_sync() is
called with the array offsets that curr_resync maps to, and
llbitmap_close_sync() leaves the syncing chunks below them dirty.
Nothing is skipped because llbitmap syncs dirty chunks again while the
array is degraded. We will fix the comment and the commit message in
v2. llbitmap was not tested.

> [Severity: Low]
> Should this range-abort walk live behind struct bitmap_operations in
> drivers/md/md-bitmap.c instead of raid10.c?

That is question 1 in the cover letter; we would like the maintainers'
view before changing it. The per-slot end_sync() loop before the walk
is indeed redundant for the classic bitmap; v2 can skip it.

Thanks,
Eric
