Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653080;
	b=niDNyUrtArEkCKgkk/owArnI1Lv5XyVRQXf6pnB+Z6krFVG25IfHUNC2IrpSLWmOWKhL
	 R9Ax03whyPWWIzuj6HSYcMBuyDTTlClqLaKK8K1KGZ6q2NffIFxk7fJkPsWdb5ZheM7nM
	 21afC7j1q5K5waAjJxY8m3sNu4ZWXMS/sQ5FLCdvdUVNqiR188e6jyufTEO6A/2yHnnph
	 1TzVwx4XcpMfWcKTbor4iv9BRbaO4sA/mlusZCRS2cTCguTmZIs/SnpkJYHZxmv/zPC2z
	 cQZFHMZdfXHWy1Q1zdkNcbBvUrUvtyg4NvtBHB/3pLapOA3RPOFQHqiwdcMLsSzux4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=m6yLCLhCyBD5jJuME6ALot2vNYA5SMrviC02ZwUEr7w=;
	b=UHn0ng0gxEWuqcZOeej618KfS/6jjbBIo4Bu+47yxAHEeP4f0da5mSXkhm/+oyepEGGE
	 b5Dw8tOFZuQeHJizdm/iChvOu8CTApoPoyRaclJHTIlxgaTkyqF9cMU5183XYMXVSOzR9
	 5siAZOZM+3xF46YTvbJ/RAHipqWksODH80MsNzraVLvF7osT/fNCtO7qJxk77W3spCvSM
	 BqMGjaOfyQvL+rcP/PW7gW30njcdudOjALnHqPEdjBh3xys9zrWy59q9SdBcO1fzo/Ms/
	 BqAHCAqZoaANVIZgbagMbln0/AzY4Yal6fayXEQe6KvLzfK7cHU6916ZdRMLcr1KbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIwYKGl4;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9C8606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 14:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIwYKGl4
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2248085a91.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 06:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653079; x=1797257879; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m6yLCLhCyBD5jJuME6ALot2vNYA5SMrviC02ZwUEr7w=;
        b=eIwYKGl4cKuzuNPJqelIL0pOD5iNxyXRVy9gcr+gtMj66ZBoP5SzHsBwi0jk3U3zAZ
         UrrFIRa86zm4dBs8ILHalo0PCjZk6PME1jnOZYCnzAY9EQbZgNbgVHSLoG9UGT0o7Bjp
         fKnaOAxS26H1u9xlCKuCjqxFpNCYulb/E7ofJnRniBYY5OAzCAEx5BaTQY6lRxX3fbbb
         0hL/BAOKKZk1Viz1A3mo2p7BSKVmBPOx3Rr6k/ep5UYZs3MNNoEC/lbYtdf8J6jltQXa
         D4NrZmP8UpfBwfuobE9f79g28Ci94tkRUGsRsuUUWWec/x8tHHBCFsjUFbW7qbUVMNkw
         TqyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653079; x=1797257879;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6yLCLhCyBD5jJuME6ALot2vNYA5SMrviC02ZwUEr7w=;
        b=iewov0HRPngB7JVwkXQORCgvvi1f6KwHCTabl9ahYWG8MHi/x0/aZJeYwRK0JBjJ4D
         wnQDBgGP0vM2rPO+mPbwIAyG4n+jhf+T0yfbRZJPLzJYnYKPB0Hah7Al/WC9kFHyZ1vL
         +fdJvzaM4KTQSWRvUuXvRtKOgRUdF0caNgIe2ySqL9zRDAPrfdffHnKfiPCkWcStZmFM
         GwFrxrLkr7LpBcTd15KVjpxKN7jFcbJGZBsohEWTVRjVZp/PlnHKRuBFHSxcPseUXSlx
         BZBAYe934n31nbmIccJwBIv+XC12YpOwr3NlgPi4NnZhYLUGz7Briehx/Ex9i+UbFl8X
         KpQQ==
X-Gm-Message-State: AB4q+uGNa1gpDZ65ROJ1oWdieEqctp56GpU5qOzrXeUiqwJkXrJ9ScyP
	00I22XYHSte3rtInpUZQQBK8p/2rWpJ/dikBswFct1yIjL2bqoPZVp1YV90pyvN5GC4=
X-Gm-Gg: AZFdTZdTFtFbC7E+LcEBfhgnujjQkpGv7YLak3jtz8hbNtlE1gly09X5nSeec6XrEw8
	CD8BT/3A4xqksloGGoBHj8AhicIOGRr2hGI0ybdqPOZCsxWxLX5mQcflTSfHEDnf7yDO5gNtvji
	m/MZDSA6jqHtweENjIrgI/rZeJTKooXN5LiAzA+kKdnRz+bTXLHAV9joCDpNhlVY+bBKuIXxjg2
	soR82X44nRgnXrWkB9Rwvhg0ItZSx6a5Banpvm2erl6n4Cd/TABQLGhFlxKi55mxV/8VxvXxV8C
	eheXM+makYVtOKCT1il3jVVqaZk08HaYAWlNmCSKPLH3QfF7tY3uh4ezTBjKLUw/NN1uDNokhx+
	79klzTocL5Sr+6QwAS/YCvCfrvJEmO8xI2HN6hbjExk+93UOAyLAPbiRrjF6i47VVEcEWq0+KPm
	IgYC5EQNmldiFPqjKfF6xKmRrbC53+0hqg+qvZtZ6ePPS4Xg0qFcfeX46+2UGUR1fIYHS+4kQXe
	s4PB/b4Wex/mlWUD3nqLdKjwfuZgnc18RXiRkmPQOq6b+i5QQNzsjG/MefStrgX2rC9iBb/fEkL
	w+Tu8OAxkK0QcWvi18sTZs+TAaUv+1EI9sI88YOtDmcxqNrylkOncoThzr+yDm4owduc
X-Received: by 2002:a17:90b:1dc1:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b5e067f4b8mr10961918a91.37.1796653079221;
        Mon, 07 Dec 2026 06:17:59 -0800 (PST)
Received: from [10.0.2.15] ([136.226.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168d3e2fsm6269015a91.2.2026.12.07.06.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:58 -0800 (PST)
Message-ID: <f492c2b3d94b46d9fbf5f5882b9b5d721d5231e7.camel@gmail.com>
Subject: Re: [PATCH] nvme-fabrics: avoid reviving a nvme_host on reuse
From: Martin George <martinus.gpy@gmail.com>
To: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org
Date: Mon, 07 Dec 2026 19:47:56 +0530
In-Reply-To: <sashiko-outbox-253791@kernel.org>
References: <20261207100845.9637-1-marting@netapp.com>
	 <sashiko-outbox-253791@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 10:23 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-fabrics: missing Fixes trailer for nvmf_host_add() UAF
> fix
> --
>=20
> commit e5bd9328c8e8cf09aa8ce4a3f9c690150690c412
> Author: Martin George <martinus.gpy@gmail.com>
>=20
> > nvme-fabrics: avoid reviving a nvme_host on reuse
> >=20
> > nvmf_host_add() reuses a matching host from nvmf_hosts with
> > kref_get().
> > But nvmf_host_destroy() drops the last reference before taking
> > nvmf_hosts_mutex to unlink the host, leaving a window where the
> > host is
> > still on the list with a zero refcount. A concurrent
> > nvmf_host_add() can
> > then kref_get() that dying host and use it after it is freed
> > (use-after-free).
> >=20
> > Use kref_get_unless_zero() instead and skip such a host, as
> > __nvme_find_get_subsystem() already does for the identical
> > nvme_subsystem lookup.
> >=20
> > Signed-off-by: Martin George <marting@netapp.com>
>=20
> [Severity: Low]
> This fixes a use-after-free introduced when kref_get() was added on
> host
> reuse in nvmf_host_add().=C2=A0 Should this include a Fixes tag for stabl=
e
> backport tracking?
>=20

Noted. I will send a v2 of this patch with the Fixes tag included.

-Martin
