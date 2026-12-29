Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515639;
	b=EpF55d+M42Lp9yUD8TvNcmdqnlh6LWp5qBh/AFrfG18IlDukdlhdE1gnrKSq7Ga40bl8
	 lwiuOb6cjZREhjS5X/f8p502hS7FGUGsiqKhisai6RQc9veeYAA8paNW03u+zSZuJlSAQ
	 zJ1N8FvxJXi3ya6t11+yb+JbzUrusrkI6kf9zhAzldxCm+4A+tzc8WAFE5JsAnCCkbEAW
	 ECdECotVpu0oRovoqjyE8goWLntvw1FgWFoLHBp3HsvVwFn5h6K0SWhMg/m0LQf3RLlyn
	 nEOXgsIcDxTK1yV5k1W0SLOm0XC3xSv9u1D+SHD6c1BoCSRuuVCsz9uT0+AYlwHdSRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=;
	b=4+KhWZHY68Axa0L9DoSs6KBXkmGHORR5rK+ENLP1tRC2x/H9eTlHKUy3LblkDT+eHo2j
	 fwyLbMqKIo8bDGmq2OpQQepEHGmedEYr+zEKO4wvOh5XSsh/yY4xOEJK00QZvZyd1AOVU
	 rK0cSqk13ILe3NPhSLApHfgMrjcb7fOTLmmg0GRrfWJWyzkdg2sWiB/fEhPW43EGzrRiK
	 /4/HeSso6xLjMQWEgDW5BQNIq9JgJBw/M+7Zl5d9XXJQBWxU/A5OElV0lXVb8gkUxDytp
	 hUR0rti8ahhESSqIfCk9xnp6xxi+DohV9yQP8wc6Wj9B1LmjwRhDuMGp9GPzi6cCKjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVdjSvKC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66840606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 03:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVdjSvKC
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-953020da262so880634785a.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 19:40:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798515638; cv=none;
        d=google.com; s=arc-20260327;
        b=oIP2O4NF/OykYr2rfRgGnZ74rzSYE+orISsM1IqEH0bDx/RlFJv6dMa4j/pEBvUKOH
         0A7sgNAef+gCTIXdXdstHmqrDIv8kMQmcgzfWt8AA3ejoaBcaaplUontZ5yb3Um+Vvf8
         KWUJ97Z5QMYGToEfM77HtvpmdTToZYBHUsksFJODUDyhrhjgtk85VfIrG/R02eA4xTss
         ML+4JEoCub8F66HHnpazHJeijoKGCxHzEF57mTM9lhhDfT91oWb2LkeYRjFk8AI0nlvv
         B3KZfpyzj5vES830tBSVRY4OGwa5P1broY/fvT0T3MAq2q5CnzdAfPYNPe26/vi78eLA
         wKPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=;
        fh=nDMa0zrwZNL2Lzj3urQUVoPcsZp4lgnNi1CpLw33vSE=;
        b=URmsw6PxELTyXF8sk599VvC25SG046NmEmfqSv2c1kbb3v1o+/Q/7xNY6u/OoOwzIX
         82adB6ww3a0yNLqVOtlqPQU0/lX8chX1tBOwLHfngTSWzTprIXEqTr6GMdwL6UDsn2yk
         M9B+eFp3cK6xCmsRNZ/VMA6DgYjuSDSMdT6TVqHJkN7jQ9f4uWq7X/peDJ8C5msjHn84
         al0sJOKmB80h5JuvaviZXjALlubzEt8o79eW3SxuMtZTiSYmP4mEZymxLKF+Aff1IkAG
         BxYyrSPfpPP0PRyuTEsweS5F4T0yQ321t7OanHe2nabYah5ATBRqziKLv+Ia0Z7KAESI
         NS9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515638; x=1799120438; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=;
        b=EVdjSvKCLoNUIAAAM3pV6g2/bMMHBviNC3d4iZr4zx6QpUTlTOnFQsDn0X/wpLdbvP
         28wKj+fGsSXqcfcpXHfGtQrBwicLwLp/ItC9BKEASqSm84qxaQGCsRb/+Qv+F3eisW7f
         EmNAdSPJD/7/U+tiWQfEJBXPlEmgCSGSPCb8/wfCTK6LJbRvxFbzvgUwQ/CaUv2csUyh
         j0RVKf/8eN2uPIaW+m9dq6hW/SMXGwoj5cKTCcEEoYt9TgdYpPzcHp2xQBsMBpUOMyhU
         21Oekd9YJKsykdLXhZ2Q79JV2FzsiIr5WeMFmBvvH8iVAS7SPi6qZAp6t7lerURvS5/v
         vaVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515638; x=1799120438;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=;
        b=w+MHkSN8NWoOanIe2w7OIlxVFHmCpzgRVvuoFfJAY/CA8180QY4cz6tJ7rDzkDMtSz
         ovfcMxB/BwdM25pnIPnw5SURy7ukZSJxwnvrs778CznkOetdZP0TpFQqc33xW2pLmO9E
         tQ0+G2hQ5SmSwm4LbF1g7FbTLIxVPw8rPU3xo5mb/wHWd7HoBRD8O68wPDWo7zmbvRtc
         6NdIaCfBVHdaHexntzStkjQazFInRYj+sZSgFdNEJ8orM0Q8ZuVZQDXmWR59Odolp8NQ
         qj0HjwL0lei9rjKtZjhoxEse0SYBJez7ICtCo6FWHbzlZJ3KMb/ZRfySJk16Ki2nGYjQ
         UrMw==
X-Gm-Message-State: AB4q+uFeUvBC4v8OhxnG4qxFnVkpnZpYAJupWdaJOD3KNZQ/bN1nrPba
	xDpoVb870lvf5GuFWV9s4ffW54gCSIa/kQ8aWsP977+eSAblYe9dglZjmmJ10JfMSGvV5GQGSvb
	OLqbRSbBp3c/SZw92RVRe/gcN6q5b330=
X-Gm-Gg: AZFdTZeho75mVBgY4APm/kwbLCtoFBnS27X9KAuqVfgZBWBEYPnJGDXU0uCc4OB2EWr
	zJJ+gZ/1JHbbkszZB9T7VLvE/InMnwj8lTV6EY9IC+wGgNh+cyCNN5/GQI/238SHEreorU8cpeq
	/45E6tiyUHWLz/sb82uccaPCMdEsZ66p8JdXdvHHwhzsGDSrGrUjJdHknyhgAMLgRga9QM+qSS9
	Y97N4ZgTmhgPvvxNadGtzjfCZkijwA19MnPDEOSRh4QYkyKjvRPv9Rvx9TFcfleFrBWxyYed/Uj
	z0wNE+GVoemHa1lrI6SLZGh0WHKpk4VadVn6FOIzDfgc5IDMGBCYBqMoj1cN8pWIe1hRHc5NyLn
	xE6bSEgmRxsLMtZHjScL9lcf9cqS2HM+U7B3DVmL0KpRuavc0Gjydqs83yRtJRfqkMXml95RQiv
	2k6kiruVORd/TC2vpuL+qhr4NhMwakns+HGflbTTX/4082AhNL8cHK2nye5cfVT0doWCHjTfsZQ
	cqPpgQbQ1GiTOm6NeEyPKdw
X-Received: by 2002:ad4:5d61:0:b0:924:7eaa:2db0 with SMTP id
 6a1803df08f44-9249fe7af01mr420842166d6.49.1798515638261; Mon, 28 Dec 2026
 19:40:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
 <sashiko-outbox-288693@kernel.org> <CAF+NdqHd15SswW130LUnnVTTjexj5JVcyi_WqAF2jsZ-HFub2w@mail.gmail.com>
 <943cf508-b854-4230-9e5a-253b3dba6174@linux.ibm.com>
In-Reply-To: <943cf508-b854-4230-9e5a-253b3dba6174@linux.ibm.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Tue, 29 Dec 2026 09:10:15 +0530
X-Gm-Features: Aa3M54qjr_OtICC06mgJNzFnI5accQ2boGIK668XlX5mALXmSS7jo_5GvR9_fEU
Message-ID: <CAF+NdqH9FRWOjCFgDabK+MGOeEzKpm0YCQxtte00_wBOwqGH8g@mail.gmail.com>
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue teardown
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org, 
	hch@lst.de, sagi@grimberg.me, kch@nvidia.com, kbusch@kernel.org, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Nilay,

Thanks for the review. I agree, struct nvmet_ctrl is the better place
for it. I will send a v2 with a flag there, set and checked under
ctrl->lock.

The PCI endpoint driver creates the admin queue again on the same
controller, so v2 will also clear the flag in nvmet_sq_create().

Thanks,
Soumyadip

On Mon, 28 Dec 2026 at 18:36, Nilay Shroff <nilay@linux.ibm.com> wrote:
>
> On 12/26/26 1:12 PM, Soumyadip Saha wrote:
> >> Can percpu_ref_is_dying() race on sq->ref.percpu_count_ptr here?
> >
> > Yes, it is an unmarked read that can run at the same time as the kill.
> > I think it is harmless, because both results are handled:
> >
> > - If the AER sees the reference as live, it is added under ctrl->lock.
> >    nvmet_sq_kill() calls nvmet_async_events_failall() after the kill, and
> >    that takes ctrl->lock as well, so the AER is completed there.
> >
> > - If the AER sees the reference as dying, it is completed directly.
> >
> > Once nvmet_async_events_failall() has run, a later AER always sees the
> > dying reference, because both sides take ctrl->lock. The DEAD bit is not
> > cleared while the request holds its reference.
> >
> > KCSAN could still report it. If you prefer, I can send a v2 that uses a
> > flag in struct nvmet_sq, set and checked under ctrl->lock, instead of
> > percpu_ref_is_dying().
> >
> Yes, your changes fix the original race. However, I don't think we need
> to couple AER processing with the percpu reference state.
>
> I'd suggest adding a flag to struct nvmet_ctrl rather than struct nvmet_sq.
> AERs are submitted only through the admin queue, so adding the flag to
> struct nvmet_sq would unnecessarily introduce AER-specific state into every
> I/O queue. Moreover, all other AER-related state is already maintained in
> struct nvmet_ctrl.
>
> Thanks,
> --Nilay



-- 
Regards,
Soumyadip Saha
