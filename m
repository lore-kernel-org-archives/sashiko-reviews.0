Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.99.148.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740115;
	b=Y703pCIi0eITINDVA0U6pd/bXooEEbdpJmDEvM2qj+BfIwMi2P6FKtbLlazCpzDIrjPN
	 WEBDkqUfu5h7yacO1PISwo/z9B5VGIX44fjCdo06tKm4gJ0fPh7qJe3Orer5llVkUT7mN
	 lycZbDZhBd6o3rBqXLGklXhiFgdyI7YsnPV7J9s2eFVlx4g4XcNbtmBVMyLrSCled4ZLb
	 KbHQEs71LKO0HJMn77Xso3xQzAGTO69rUhO5Jk5+/1aIbjNA2T0iqMvdL+xKlTSXXPv2V
	 oTH+y9BIVdK7PSD4W0QLtWG97hP+G3rs4sBfUA9WfMMCI+NCrOEvJqSYvlEeG0LwHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740115;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=QqLWNmFlMJ6MNDD5IUOYvGAoSUqLOHxudD9uvavj1GQ=;
	b=FzYcHazXdukGL6pFBRLVA4ghwGodyM7C9Jl5sOTelRHVtS0hGbyASi8duY2DXKnEwzYj
	 f2QeXv+Sp1XAwEBcJ6ai7Ebq/E4SyIBcnPpJ1Zv5IXrngXR+AFOSvIYIOV7L9tncwbExh
	 WXSepgCYgb2HzCEfvcEWpo7DoBqp/+APf8siNO6tj5EBSvW4L0T2Cl1n8m4hRdM+XvSIW
	 f4Na55U4I1khuZVw3OqwDqv0nmDLT4X1cGTvp7gAJOgxodxZOQZfCOJ/4l0CH55/786xo
	 D31GuuM5kxnDJY6EnhKWHaqMWGZQR+BOlNWrNvt6YcxO73F1qBJnX+f9Fp2mxO00FjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelittleman.net;
	spf=pass smtp.mailfrom=thelittleman.net;
	dkim=pass header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=xrATJKzx;
	arc=none smtp.remote-ip=91.99.148.243
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BE2606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 18:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=xrATJKzx
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id 1BD9F5F484;
	Thu, 31 Dec 2026 18:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798740106;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QqLWNmFlMJ6MNDD5IUOYvGAoSUqLOHxudD9uvavj1GQ=;
	b=xrATJKzxCW+qAO0EzIEzrXDxpE0NqDmUWhX8/IwqleIbtilB1emOmdg42mmMn05um208aZ
	muteVgCaWruh6t31I547YVjCcnZk2Fl9vb1b5v1NLsxKC0wjCPAUP0xN4r1zibDzFOlu/c
	n25yeW/So3QdKgLzy2cRYNT74B9/NhI=
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:01:45 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 1/6] drm/nouveau/gsp: fail control calls whose reply
 went missing
In-Reply-To: <sashiko-outbox-292056@kernel.org>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-1-bd8c7074ad9e@thelittleman.net>
 <sashiko-outbox-292056@kernel.org>
Message-ID: <de17937660084ce854eb8616e752985e@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-29 08:31 +0000, sashiko-bot@kernel.org wrote:
> Should the Fixes tag cite 50f290053d79 ("drm/nouveau: support handling 
> the
> return of large GSP message") instead?

Sure. At 4ae3a20102b2, r535_gsp_msgq_recv() couldn't return NULL, so a
control call that asked for a reply got either one or an error.

> Should this be fixed in r535_gsp_msgq_recv() instead of special-casing 
> NULL
> here?

Yeah, that seems better. r535_gsp_msg_recv() is its only caller and
passes an ERR_PTR up, so returning ERR_PTR(-EIO) for the oversized
message also covers the static info queries, which would dereference
the NULL at probe, and the control calls and allocations that would
report success. v3 will do that instead of the check in
r535_gsp_rpc_rm_ctrl_push(), with Fixes: 50f290053d79.
