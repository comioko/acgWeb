package com.acg.common;

import lombok.Data;

import java.io.Serializable;
import java.util.List;

@Data
public class PageResult<T> implements Serializable {
    private Long total;
    private Long currentPage;
    private Long pageSize;
    private Long totalPages;
    private List<T> records;

    public PageResult() {
    }

    public PageResult(Long total, Long currentPage, Long pageSize, List<T> records) {
        this.total = total;
        this.currentPage = currentPage;
        this.pageSize = pageSize;
        this.totalPages = (total + pageSize - 1) / pageSize;
        this.records = records;
    }
}
